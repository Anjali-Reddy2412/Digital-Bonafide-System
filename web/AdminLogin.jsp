<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Login - Digital Bonafide</title>

    <!-- Bootstrap CSS (optional, keeps consistency) -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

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

        /* LOGIN BOX (wide horizontal) */
        .login-box {
            width: 450px;       /* wider horizontally */
            padding: 30px 25px; /* reduced vertical height */
            margin: 50px auto;
            background-color: #f7efe5;
            border-radius: 20px;
            box-shadow: 0 12px 24px rgba(0,0,0,0.12);
            text-align: center;
        }

        .login-box h2 {
            margin-bottom: 25px;
            color: #2b2b4f;
        }

        .login-box input[type=text],
        .login-box input[type=password] {
            width: 85%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .login-box input[type=submit] {
            width: 90%;
            padding: 10px;
            margin-top: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
        }

        .login-box input[type=submit]:hover {
            background-color: #45a049;
        }

        .error { color: red; margin-top: 10px; }

        /* MOBILE RESPONSIVE */
        @media (max-width: 768px) {
            .logo-row { flex-direction: column; gap: 10px; }
            .header-title h2 { font-size: 22px; }
            .header-title h5 { font-size: 14px; }
            .login-box { width: 90%; padding: 25px; }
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
        <img src="${pageContext.request.contextPath}/Images/naac_2023.png" alt="NAAC Logo">
    </div>
</div>

<!-- LOGIN BOX -->
<div class="login-box">
    <h2>Admin Login</h2>

    <form action="AdminLoginServlet" method="post" autocomplete="off">
        <input type="text" name="username" placeholder="Username" required autocomplete="off"><br>
        <input type="password" name="password" placeholder="Password" required autocomplete="off"><br>
        <input type="submit" value="Login">
    </form>

    <div class="error">
        ${error}
    </div>
</div>

</body>
</html>
