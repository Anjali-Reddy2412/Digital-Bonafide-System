package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentloginServlet")
public class StudentloginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // MySQL connection details
    private String jdbcURL = System.getenv("BONAFIDE_DB_URL");
    private String jdbcUsername = System.getenv("BONAFIDE_DB_USERNAME");
    private String jdbcPassword = System.getenv("BONAFIDE_DB_PASSWORD");

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1️⃣ Get form parameters
        String rollNo = request.getParameter("rollno");   // make sure form input name="rollno"
        String password = request.getParameter("password");

        if (rollNo == null || password == null || rollNo.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("error", "Please enter Roll No and Password");
            request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);
            return;
        }

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            // 2️⃣ Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 3️⃣ Connect to DB
            conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            // 4️⃣ Query student_login table
            String sql = "SELECT * FROM student_login WHERE roll_no=? AND password=?";
            pst = conn.prepareStatement(sql);
            pst.setString(1, rollNo);
            pst.setString(2, password);

            rs = pst.executeQuery();

            if (rs.next()) {
                // ✅ Login success → create session
                HttpSession session = request.getSession();
                session.setAttribute("studentRollNo", rollNo); // Must match StudentDashboard.jsp

                // 5️⃣ Fetch student name from student_master
                String nameQuery = "SELECT name FROM student_master WHERE roll_no=?";
PreparedStatement pst2 = conn.prepareStatement(nameQuery);
pst2.setString(1, rollNo);
ResultSet rs2 = pst2.executeQuery();

if (rs2.next()) {
    session.setAttribute("name", rs2.getString("name"));
} else {
    session.setAttribute("name", "Student");
}
rs2.close();
pst2.close();


                // 6️⃣ Redirect to student dashboard
                response.sendRedirect("StudentDashBoard.jsp");

            } else {
                // ❌ Invalid login
                request.setAttribute("error", "Invalid Roll No or Password");
                request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database Error: " + e.getMessage());
            request.getRequestDispatcher("StudentLogin.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (pst != null) pst.close(); } catch (Exception e) {}
            try { if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }

    // Optional: allow GET request to redirect to login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("StudentLogin.jsp");
    }
}
