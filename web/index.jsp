<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Digital Bonafide Certificate System</title>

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

        /* CENTER HEADING */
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

        /* MAIN CONTENT */
        .content-box {
            max-width: 720px;
            margin: 50px auto;
            background-color: #f7efe5;
            padding: 50px 35px;
            border-radius: 28px;
            box-shadow: 0 18px 36px rgba(0,0,0,0.12);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h3 {
            font-weight: 700;
            color: #2b2b4f;
            font-size: 26px;
            margin-bottom: 8px;
        }

        .project-name {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
            font-size: 28px;
            margin: 18px 0;
            color: #2b2b4f;
            letter-spacing: 1px;
            text-transform: capitalize;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.1);
        }

        p {
            color: #555;
            font-size: 16px;
            margin-bottom: 28px;
        }

        /* BUTTONS */
        .btn-custom {
            width: 190px;
            margin: 12px;
            padding: 14px 0;
            font-size: 16px;
            border-radius: 50px;
            font-weight: 600;
            color: #fff;
            border: none;
            transition: all 0.3s ease;
        }

        .btn-student {
            background: linear-gradient(45deg, #7bc6a4, #4caf8a);
        }

        .btn-admin {
            background: linear-gradient(45deg, #f2b880, #e98b4d);
        }

        .btn-custom:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.18);
        }

        /* FOOTER */
        footer {
            margin-top: 50px;
            padding: 15px;
            text-align: center;
            font-size: 14px;
            color: #333;
        }

        /* MOBILE RESPONSIVE */
        @media (max-width: 768px) {
            .logo-row {
                flex-direction: column;
                gap: 10px;
            }

            .header-title h2 {
                font-size: 22px;
            }

            .header-title h5 {
                font-size: 14px;
            }

            .content-box {
                margin: 40px 20px;
                padding: 40px 20px;
            }
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <div class="logo-row">

        <!-- Left Logo -->
        <img src="${pageContext.request.contextPath}/Images/telangana_rising.png"
             alt="Telangana Rising Logo">

        <!-- Center Heading -->
        <div class="header-title">
            <h2>KU College of Engineering and Technology</h2>
            <h5>Kakatiya University, Warangal – 506009</h5>
        </div>

        <!-- Right Logo -->
        <img src="${pageContext.request.contextPath}/Images/naac_2023.png"
             alt="NAAC Logo">
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="content-box">
    <h4 class="project-name">Digital Bonafide Certificate System</h4>

    <p>
        A simple and secure platform for students and administrators
        to manage bonafide certificates online.
    </p>

    <a href="StudentLogin.jsp" class="btn btn-custom btn-student" aria-label="Student Login">
        Student Login
    </a>

    <a href="AdminLogin.jsp" class="btn btn-custom btn-admin" aria-label="Admin Login">
        Admin Login
    </a>
</div>

<!-- FOOTER -->
<footer>
    © <%= java.time.Year.now() %> Kakatiya University College of Engineering and Technology
</footer>

</body>
</html>
