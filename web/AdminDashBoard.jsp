<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String username = (String) session.getAttribute("adminUser");
    if (username == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | Digital Bonafide</title>

    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #dff3ea;
            color: #2b2b4f;
        }

        /* HEADER */
        .header {
            padding: 16px 30px;
            background-color: #e6e4f0;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            border-radius: 0 0 18px 18px;
        }

        .logo-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo-row img {
            height: 70px;
        }

        .header-title {
            text-align: center;
            flex-grow: 1;
        }

        .header-title h2 {
            margin: 0;
            font-size: 26px;
            font-weight: 700;
        }

        .header-title h5 {
            margin: 4px 0 0;
            font-size: 16px;
            color: #444;
        }

        /* TITLE + LOGOUT */
        .dashboard-top {
            max-width: 1000px;
            margin: 30px auto 10px;
            padding: 0 40px;
            display: grid;
            grid-template-columns: 1fr auto;
            align-items: center;
        }

        .page-title {
            text-align: center;
            font-size: 22px;
            font-weight: 600;
        }

        .logout-btn {
            padding: 8px 20px;
            border: none;
            border-radius: 20px;
            background-color: #4caf8a;
            color: white;
            font-weight: 600;
            cursor: pointer;
            margin-left: 15px;
        }

        .logout-btn:hover {
            background-color: #45a049;
        }

        /* WELCOME */
        .welcome {
            text-align: center;
            font-size: 16px;
            margin-bottom: 40px;
        }

        /* DASHBOARD GRID AS BUTTONS */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            max-width: 900px;
            margin: auto;
        }

        .stat-button {
            background-color: #f7efe5;
            border-radius: 15px;
            padding: 20px 10px;
            text-align: center;
            box-shadow: 0 8px 18px rgba(0,0,0,0.12);
            cursor: pointer;
            border: none;
            width: 100%;  /* keeps original size */
            height: auto; /* keeps original height */
            transition: none; /* removes hover transform to avoid layout shift */
        }

        .stat-button h3 {
            font-size: 22px;
            margin-bottom: 4px;
        }

        .stat-button p {
            font-size: 13px;
            margin: 0;
            color: #555;
        }

        @media (max-width: 768px) {
            .dashboard-top {
                grid-template-columns: 1fr;
                text-align: center;
                gap: 10px;
            }

            .dashboard {
                grid-template-columns: 1fr;
                padding: 0 20px;
            }
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <div class="logo-row">
        <img src="${pageContext.request.contextPath}/Images/telangana_rising.png">
        <div class="header-title">
            <h2>KU College of Engineering and Technology</h2>
            <h5>Kakatiya University, Warangal – 506009</h5>
        </div>
        <img src="${pageContext.request.contextPath}/Images/naac_2023.png">
    </div>
</div>

<!-- TITLE + LOGOUT -->
<div class="dashboard-top">
    <div class="page-title">
        Admin Dashboard - Digital Bonafide Certificate System
    </div>
    <form action="index.jsp" method="post">
        <button type="submit" class="logout-btn">Logout</button>
    </form>
</div>

<!-- WELCOME -->
<div class="welcome">
    Welcome, <b><%= username %></b>
</div>

<!-- DASHBOARD BUTTONS -->
<div class="dashboard">
    <form action="TotalRequest.jsp" method="get">
        <button type="submit" class="stat-button">
            <h3>Total Requests</h3>
        </button>
    </form>

    <form action="PendingRequestsServlet" method="get">
        <button type="submit" class="stat-button">
            <h3>Pending Requests</h3>
        </button>
    </form>

    <form action="ApprovedRequests.jsp" method="get">
        <button type="submit" class="stat-button">
            <h3>Approved Requests</h3>
        </button>
    </form>

    <form action="RejectedRequests.jsp" method="get">
        <button type="submit" class="stat-button">
            <h3>Rejected Requests</h3>
        </button>
    </form>
</div>

</body>
</html>
