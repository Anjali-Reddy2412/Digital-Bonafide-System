<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Request Bonafide Certificate</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- jQuery + Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

    <style>
        body {
            background-color: #dff3ea;
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .content-box {
            max-width: 500px;
            margin: 60px auto;
            background: #f7efe5;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        .btn-submit {
            width: 100%;
            border-radius: 30px;
            padding: 12px;
            background-color: #7bc6a4;
            border: none;
            color: white;
            font-weight: 600;
        }
    </style>
</head>

<body>

<div class="content-box">
    <h3 class="text-center mb-4">Request Bonafide Certificate</h3>

    <form action="SubmitRequestServlet" method="post">

        <!-- AUTO-FILLED ROLL NUMBER -->
        <label>Roll Number</label>
        <input type="text"
               class="form-control mb-3"
               value="${sessionScope.studentRollNo}"
               readonly>

        <label>Branch</label>
        <select name="branch" class="form-control mb-3" required>
            <option value="">-- Select Branch --</option>
            <option>CSE</option>
            <option>ECE</option>
            <option>EEE</option>
            <option>MECH</option>
            <option>CIVIL</option>
            <option>IT</option>
            <option>CSD</option>
        </select>

        <label>Year</label>
        <select name="year" class="form-control mb-3" required>
            <option value="">-- Select Year --</option>
            <option>1st Year</option>
            <option>2nd Year</option>
            <option>3rd Year</option>
            <option>4th Year</option>
        </select>

        <label>Purpose</label>
        <textarea name="purpose" class="form-control mb-3"
                  rows="3" required></textarea>

        <button type="submit" class="btn-submit">Submit Request</button>
    </form>
</div>

<!-- SUCCESS MODAL -->
<div class="modal fade" id="successModal">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Success</h5>
            </div>
            <div class="modal-body">
                Your bonafide request has been submitted successfully.
            </div>
            <div class="modal-footer">
                <button class="btn btn-success"
                        onclick="window.location.href='StudentDashBoard.jsp'">
                    OK
                </button>
            </div>
        </div>
    </div>
</div>

<!-- SHOW MODAL AFTER REDIRECT -->
<script>
    $(document).ready(function () {
        const params = new URLSearchParams(window.location.search);
        if (params.get("success") === "1") {
            $('#successModal').modal('show');
        }
    });
</script>

</body>
</html>
