<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String rollNo = (String) session.getAttribute("studentRollNo");

    if (rollNo == null) {
        response.sendRedirect("StudentLogin.jsp");
        return;
    }

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bonafide Request Status</title>

    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            background-color: #dff3ea;
            font-family: 'Segoe UI', Arial;
            padding: 30px;
        }

        .card {
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .status-pending {
            color: #ff9800;
            font-weight: bold;
        }

        .status-approved {
            color: #4caf50;
            font-weight: bold;
        }

        .status-rejected {
            color: #f44336;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="card p-4">
        <h3 class="text-center mb-4">Bonafide Request History</h3>

        <table class="table table-bordered table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>Request ID</th>
                    <th>Purpose</th>
                    <th>Request Date</th>
                    <th>Status</th>
                    <th>Download</th>
                </tr>
            </thead>
            <tbody>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

String dbURL = System.getenv("BONAFIDE_DB_URL");
String dbUsername = System.getenv("BONAFIDE_DB_USERNAME");
String dbPassword = System.getenv("BONAFIDE_DB_PASSWORD");

con = DriverManager.getConnection(dbURL, dbUsername, dbPassword);

        String sql = "SELECT id, purpose, request_date, status " +
                     "FROM student_requests WHERE roll_no=? ORDER BY request_date DESC";

        ps = con.prepareStatement(sql);
        ps.setString(1, rollNo);
        rs = ps.executeQuery();

        boolean hasData = false;

        while (rs.next()) {
            hasData = true;
            String status = rs.getString("status");

            // Determine CSS class
            String statusClass = "status-rejected";
            if ("PENDING".equals(status)) statusClass = "status-pending";
            else if ("APPROVED".equals(status)) statusClass = "status-approved";
%>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("purpose") %></td>
                    <td><%= rs.getTimestamp("request_date") %></td>
                    <td class="<%= statusClass %>"><%= status %></td>
                    <td>
<%
            if ("APPROVED".equals(status)) {
%>
                        <a href="DownloadBonafideServlet?id=<%= rs.getInt("id") %>" 
                           class="btn btn-sm btn-success">Download</a>
<%
            } else {
%>
                        -
<%
            }
%>
                    </td>
                </tr>
<%
        }

        if (!hasData) {
%>
                <tr>
                    <td colspan="5" class="text-center text-muted">
                        No bonafide requests found
                    </td>
                </tr>
<%
        }

    } catch (Exception e) {
        out.println("<tr><td colspan='5'>Error loading data: " + e.getMessage() + "</td></tr>");
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>

            </tbody>
        </table>

        <div class="text-center mt-3">
            <a href="StudentDashBoard.jsp" class="btn btn-secondary">Back</a>
        </div>
    </div>
</div>

</body>
</html>
