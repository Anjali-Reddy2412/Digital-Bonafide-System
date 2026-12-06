package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SubmitRequestServlet")
public class SubmitRequestServlet extends HttpServlet {

    private static final String DB_URL =System.getenv("BONAFIDE_DB_URL");
    private static final String DB_USER = System.getenv("BONAFIDE_DB_USERNAME");
    private static final String DB_PASS = System.getenv("BONAFIDE_DB_PASSWORD");

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String rollNo = (String) session.getAttribute("studentRollNo");

        if (rollNo == null) {
            response.sendRedirect("StudentLogin.jsp");
            return;
        }

        String branch = request.getParameter("branch");
        String year = request.getParameter("year");
        String purpose = request.getParameter("purpose");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO student_requests "
                       + "(roll_no, branch, `study_year`, purpose, status) "
                       + "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, rollNo);
            ps.setString(2, branch);
            ps.setString(3, year);
            ps.setString(4, purpose);
            ps.setString(5, "PENDING");

            ps.executeUpdate();

            ps.close();
            con.close();

            response.sendRedirect("RequestBonafide.jsp?success=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error submitting request");
        }
    }
}
