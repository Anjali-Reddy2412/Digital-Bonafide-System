<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String admin = (String) session.getAttribute("adminUser");
    if (admin == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Total Bonafide Requests</title>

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

        .status-pending { color: #ff9800; font-weight: bold; }
        .status-approved { color: #4caf50; font-weight: bold; }
        .status-rejected { color: #f44336; font-weight: bold; }

        .back-btn {
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">
    <div class="card p-4">
        <h3 class="text-center mb-4">Total Bonafide Requests</h3>

        <table class="table table-bordered table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th>
                    <th>Roll No</th>
                    <th>Branch</th>
                    <th>Year</th>
                    <th>Purpose</th>
                    <th>Status</th>
                    <th>Request Date</th>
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

        String sql = "SELECT * FROM student_requests ORDER BY request_date DESC";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {
            found = true;
            String status = rs.getString("status");
%>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("roll_no") %></td>
                    <td><%= rs.getString("branch") %></td>
                    <td><%= rs.getString("study_year") %></td>
                    <td><%= rs.getString("purpose") %></td>
                    <td class="
                        <%= "PENDING".equals(status) ? "status-pending" :
                            "APPROVED".equals(status) ? "status-approved" :
                            "status-rejected" %>">
                        <%= status %>
                    </td>
                    <td><%= rs.getTimestamp("request_date") %></td>
                </tr>
<%
        }

        if (!found) {
%>
                <tr>
                    <td colspan="7" class="text-center text-muted">
                        No requests found
                    </td>
                </tr>
<%
        }

    } catch (Exception e) {
%>
                <tr>
                    <td colspan="7" class="text-center text-danger">
                        Error loading data
                    </td>
                </tr>
<%
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception e) {}
        try { if (ps != null) ps.close(); } catch (Exception e) {}
        try { if (con != null) con.close(); } catch (Exception e) {}
    }
%>

            </tbody>
        </table>

        <!-- GO BACK BUTTON -->
        <div class="text-center back-btn">
            <a href="AdminDashBoard.jsp" class="btn btn-secondary">
                Go Back
            </a>
        </div>

    </div>
</div>

</body>
</html>
