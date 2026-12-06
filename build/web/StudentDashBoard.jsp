<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String rollNo = (String) session.getAttribute("studentRollNo"); // <--- match servlet
    if (rollNo == null) {
        response.sendRedirect("StudentLogin.jsp");
        return; // stops further execution
    }
    String name = (String) session.getAttribute("name");
%>


<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <title>Student Dashboard - Digital Bonafide</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #dff3ea;
            min-height: 100vh;
            color: #2b2b4f;
        }

        /* HEADER (same as index/login/register) */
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
            width: 100%;
        }

        .logo-row img { height: 70px; width: auto; }

        .header-title {
            text-align: center;
            line-height: 1.3;
            flex-grow: 1;
        }

        .header-title h2 {
            font-size: 26px;
            font-weight: 700;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #2b2b4f;
        }

        .header-title h5 {
            font-size: 16px;
            font-weight: 500;
            margin: 4px 0 0 0;
            color: #444;
        }

        /* WELCOME MESSAGE */
        .welcome {
            text-align: center;
            margin-top: 12px;
            font-size: 16px;
        }

        .welcome b { color: #1e90ff; }

        /* DASHBOARD CONTAINER */
        .container {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 50px;
            flex-wrap: wrap;
        }

        /* BOXES */
        .box {
            background-color: #f7efe5;
            padding: 30px;
            width: 240px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .box:hover { transform: translateY(-5px); }

        .box h2 { margin-bottom: 10px; color: #2b2b4f; }
        .box p { font-size: 14px; color: #555; }

        .box button {
            margin-top: 15px;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
            font-size: 15px;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .box button:hover { background-color: #45a049; }

        /* MOBILE RESPONSIVE */
        @media (max-width: 768px) {
            .logo-row { flex-direction: column; gap: 10px; }
            .header-title h2 { font-size: 22px; }
            .header-title h5 { font-size: 14px; }
            .container { flex-direction: column; gap: 20px; align-items: center; }
            .box { width: 80%; }
        }
    </style>
</head>
<body>

<!-- HEADER -->
<div class="header">
    <div class="logo-row">
        <img src="${pageContext.request.contextPath}/Images/telangana_rising.png" alt="Telangana Rising Logo">
        <div class="header-title">
            <h2>KU College of Engineering and Technology</h2>
            <h5>Kakatiya University, Warangal – 506009</h5>
        </div>
       <div style="text-align:center;">
    <img src="${pageContext.request.contextPath}/Images/naac_2023.png" alt="NAAC Logo">
    <br>
    <form action="LogoutServlet" method="post">
    <button type="submit">Logout</button>
</form>

</div>

    </div>

    <div class="welcome">
        Welcome, <b><%= name %></b> (Roll No: <b><%= rollNo %></b>)
    </div>
</div>

<!-- DASHBOARD BOXES -->
<div class="container">

    <!-- Request Bonafide -->
    <div class="box">
        <h2>Request Bonafide</h2>
        <p>Apply for a bonafide certificate</p>
        <form action="RequestBonafide.jsp" method="get">
            <button type="submit">Request</button>
        </form>
    </div>

    <!-- Check Status -->
    <div class="box">
        <h2>Check Status</h2>
        <p>View bonafide request status</p>
        <form action="CheckStatus.jsp" method="get">
            <button type="submit">Check</button>
        </form>
    </div>

</div>

</body>
</html>
