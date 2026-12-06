package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterServlet") // This URL must match your form action
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // MySQL connection details
    private String jdbcURL = System.getenv("BONAFIDE_DB_URL");
    private String jdbcUsername = System.getenv("BONAFIDE_DB_USERNAME");    // replace with your MySQL username
    private String jdbcPassword = System.getenv("BONAFIDE_DB_PASSWORD");     // replace with your MySQL password

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rollno = request.getParameter("rollno");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            // 1️⃣ Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2️⃣ Connect to database
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            // 3️⃣ Check if roll number exists in student_master
            String checkStudent = "SELECT * FROM student_master WHERE roll_no=?";
            pst = conn.prepareStatement(checkStudent);
            pst.setString(1, rollno);
            rs = pst.executeQuery();

            if (!rs.next()) {
                request.setAttribute("error", "Roll number not found in student records!");
                request.getRequestDispatcher("StudentRegister.jsp").forward(request, response);
                return;
            }
            rs.close();
            pst.close();

            // 4️⃣ Check if roll number already registered
            String checkLogin = "SELECT * FROM student_login WHERE roll_no=?";
            pst = conn.prepareStatement(checkLogin);
            pst.setString(1, rollno);
            rs = pst.executeQuery();
            if (rs.next()) {
                request.setAttribute("error", "Roll number already registered!");
                request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);
                return;
            }
            rs.close();
            pst.close();

            // 5️⃣ Insert new login
            String insertSQL = "INSERT INTO student_login (roll_no, password) VALUES (?, ?)";
            pst = conn.prepareStatement(insertSQL);
            pst.setString(1, rollno);
            pst.setString(2, password); // Optional: hash the password later
            pst.executeUpdate();

            // 6️⃣ Forward to login page with success message
            request.setAttribute("message", "Registered successfully! Please login.");
            request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Something went wrong: " + e.getMessage());
            request.getRequestDispatcher("StudentRegister.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pst != null) pst.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}