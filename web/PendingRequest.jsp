<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*" %>

<%
    // Admin session check
    String username = (String) session.getAttribute("adminUser");
    if (username == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Pending Bonafide Requests</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #dff3ea; /* pastel green like previous page */
            min-height: 100vh;
            padding: 20px 0;
        }

        .card-container {
            max-width: 1000px;
            margin: 0 auto;
            background-color: #f7efe5; /* soft beige */
            padding: 30px 25px;
            border-radius: 28px;
            box-shadow: 0 18px 36px rgba(0,0,0,0.12);
        }

        h3 {
            text-align: center;
            font-weight: 700;
            color: #2b2b4f;
            margin-bottom: 25px;
        }

        table {
            border-radius: 15px;
            overflow: hidden;
        }

        th {
            background-color: #7bc6a4;
            color: white;
            font-weight: 600;
            text-align: center;
        }

        td {
            text-align: center;
            vertical-align: middle;
        }

        .btn-success {
            border-radius: 50px;
            padding: 5px 12px;
            background-color: #7bc6a4;
            border: none;
            transition: 0.3s;
        }

        .btn-success:hover {
            background-color: #4caf8a;
            color: white;
        }

        @media (max-width: 768px) {
            .card-container {
                margin: 10px;
                padding: 20px 15px;
            }
        }
    </style>
</head>
<body>

<div class="card-container">
    <h3>Pending Bonafide Requests</h3>

    <table class="table table-bordered table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Roll No</th>
                <th>Branch</th>
                <th>Year</th>
                <th>Purpose</th>
                <th>Status</th>
                <th>Request Date</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");

String dbURL = System.getenv("BONAFIDE_DB_URL");
String dbUsername = System.getenv("BONAFIDE_DB_USERNAME");
String dbPassword = System.getenv("BONAFIDE_DB_PASSWORD");

con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);

                String sql =
    "SELECT * FROM student_requests WHERE status = 'PENDING' ORDER BY request_date DESC";

                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("roll_no") %></td>
                <td><%= rs.getString("branch") %></td>
                <td><%= rs.getString("Study_year") %></td>
                <td><%= rs.getString("purpose") %></td>
                <td><%= rs.getString("status") %></td>
                <td><%= rs.getTimestamp("request_date") %></td>
                <td>
                    <form action="GenerateBonafide.jsp" method="post" target="_blank">
                        <input type="hidden" name="requestId" value="<%= rs.getInt("id") %>">
                        <button type="submit" class="btn btn-success btn-sm">Generate Bonafide</button>
                    </form>
                </td>
            </tr>
        <%
                }

            } catch(Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                try { if(rs != null) rs.close(); } catch(Exception ex){}
                try { if(ps != null) ps.close(); } catch(Exception ex){}
                try { if(con != null) con.close(); } catch(Exception ex){}
            }
        %>
        </tbody>
    </table>
</div>
        <div class="text-center mt-4">
    <a href="AdminDashBoard.jsp" class="btn btn-secondary">
        Go Back
    </a>
</div>


</body>
</html>
