<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Login - Digital Bonafide</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #dff3ea;
            min-height: 100vh;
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
            width: 100%;
        }

        .logo-row img {
            height: 70px;
            width: auto;
        }

        .header-title {
            text-align: center;
            line-height: 1.3;
            flex-grow: 1;
        }

        .header-title h2 {
            font-size: 26px;
            font-weight: 700;
            color: #2b2b4f;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .header-title h5 {
            font-size: 16px;
            font-weight: 500;
            color: #444;
            margin: 4px 0 0 0;
        }

        /* LOGIN FORM BOX (wider & shorter) */
        .login-box {
            width: 450px;           /* wider horizontally */
            padding: 30px 25px;     /* reduced vertical padding */
            margin: 40px auto;      /* less vertical space from top */
            background-color: #f7efe5;
            border-radius: 20px;
            box-shadow: 0 12px 24px rgba(0,0,0,0.12);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .login-box h2 {
            color: #2b2b4f;
            margin-bottom: 25px;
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
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
        }

        .login-box input[type=submit]:hover { background-color: #45a049; }

        a { font-size: 14px; display: block; margin-top: 10px; color: #4CAF50; }
        .error { color: red; margin-top: 10px; }

        /* MOBILE RESPONSIVE */
        @media (max-width: 768px) {
            .logo-row {
                flex-direction: column;
                gap: 10px;
            }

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

<!-- LOGIN FORM -->
<div class="login-box">
    <h2>Student Login</h2>

    <form action="StudentloginServlet" method="post">
        <input type="text" name="rollno" placeholder="Roll Number" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <input type="submit" value="Login">
    </form>

    <a href="StudentRegister.jsp">New User? Register Here</a>

    <div class="error">
        ${error}
    </div>
</div>

</body>
</html>
