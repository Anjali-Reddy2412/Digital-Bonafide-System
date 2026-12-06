<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String requestId = request.getParameter("id"); // PK in student_requests
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    // Variables
    String rollNo = "", studentName = "", fatherName = "", branch = "", studyYear = "", purpose = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

String dbURL = System.getenv("BONAFIDE_DB_URL");
String dbUsername = System.getenv("BONAFIDE_DB_USERNAME");
String dbPassword = System.getenv("BONAFIDE_DB_PASSWORD");

con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);

        // If no request ID is provided, fetch the first pending request
        if(requestId == null || requestId.trim().isEmpty()) {
            ps = con.prepareStatement("SELECT id FROM student_requests WHERE status='Pending' LIMIT 1");
            rs = ps.executeQuery();
            if(rs.next()) {
                requestId = String.valueOf(rs.getInt("id"));
            } else {
                out.println("<h3>No pending requests found.</h3>");
                return;
            }
            rs.close();
            ps.close();
        }

        // Fetch purpose and roll_no from student_requests
        String sql1 = "SELECT roll_no, purpose FROM student_requests WHERE id=?";
        ps = con.prepareStatement(sql1);
        ps.setInt(1, Integer.parseInt(requestId));
        rs = ps.executeQuery();
        if(rs.next()) {
            rollNo = rs.getString("roll_no");
            purpose = rs.getString("purpose");
        } else {
            out.println("<h3>Request not found.</h3>");
            return;
        }
        rs.close();
        ps.close();

        // Fetch all student details from student_master
        ps = con.prepareStatement("SELECT * FROM student_master WHERE roll_no=?");
        ps.setString(1, rollNo);
        rs = ps.executeQuery();
        if(rs.next()) {
            studentName = rs.getString("name");
            fatherName = rs.getString("father_name");
            branch = rs.getString("branch");
            studyYear = rs.getString("study_year");
        } else {
            out.println("<h3>Invalid Roll Number in student_master.</h3>");
            return;
        }

    } catch(Exception e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    } finally {
        try { if(rs != null) rs.close(); } catch(Exception e){}
        try { if(ps != null) ps.close(); } catch(Exception e){}
        try { if(con != null) con.close(); } catch(Exception e){}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bonafide Certificate</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body { background-color: #dff3ea; padding: 30px 0; font-family: 'Segoe UI', Arial; }

        .certificate {
            background: #fff;
            max-width: 800px;
            margin: auto;
            padding: 40px 50px 120px 50px; /* space at bottom for stamp/signature */
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            position: relative;
        }

        h2,h3,h4 { text-align:center; color:#2b2b4f; }
        .line { border-bottom:1px solid #ccc; margin:20px 0; }

        p {
            font-size:16px;
            line-height:1.8;
            text-align:justify;
            margin-bottom: 120px; /* space for stamp/signature */
        }

        .signature {
            position: absolute;
            bottom: 40px;
            right: 50px;
            text-align: center;
        }

        .stamp {
            display: none;
            width: 120px;
            margin-bottom: 10px; /* space between stamp and signature */
        }

        .btn-area { margin-top:30px; text-align:center; }
        .btn-custom { border:none; padding:8px 20px; border-radius:6px; color:white; font-weight:600; margin:0 6px; }
        .btn-reject { background:#9e9e9e; }
        .btn-stamp { background:#555; }
        .btn-approve { background:#3d9970; }

        input#attendance { width:80px; text-align:center; }
    </style>

    <script>
        function stampCertificate() {
            document.getElementById("stamp").style.display = "block";
        }

        function approveCertificate() {
            var att = document.getElementById("attendance").value;
            if(att=="" || att<0 || att>100){
                alert("Enter valid attendance percentage");
                return;
            }
            // Show Approved alert before redirect
            alert("Request Approved Successfully!");
            window.location.href = "ApproveBonafideServlet?id=<%=requestId%>&attendance="+att;
        }

        function rejectCertificate() {
            if(confirm("Reject this request?")) 
                window.location.href="RejectRequestServlet?id=<%=requestId%>";
        }
    </script>
</head>
<body>

<div class="certificate">

    <h2>KU College of Engineering and Technology</h2>
    <h4>Kakatiya University, Warangal – 506009</h4>
    <div class="line"></div>
    <h3>BONAFIDE CERTIFICATE</h3>

    <p>
        This is to certify that Mr./Ms. <strong><%=studentName%></strong>,
        S/O or D/O Mr. <strong><%=fatherName%></strong>,
        bearing Roll No <strong><%=rollNo%></strong>,
        is a student of <strong><%=studyYear%></strong> year
        in the branch of <strong><%=branch%></strong>.
        This certificate is issued for the purpose of <strong><%=purpose%></strong>.
        The student's attendance for the academic year is
        <input type="number" id="attendance">%.
        He/She is a bonafide student of this institution.
    </p>

    <!-- Signature + Stamp -->
    <div class="signature">
        <img src="Images/Stamp.jpg" id="stamp" class="stamp">
        <br>
        _____________________<br>
        Principal
    </div>

    <div class="btn-area">
        <button class="btn-custom btn-reject" onclick="rejectCertificate()">Reject</button>
        <button class="btn-custom btn-stamp" onclick="stampCertificate()">Stamp</button>
        <button class="btn-custom btn-approve" onclick="approveCertificate()">Approve</button>
    </div>

</div>

</body>
</html>
