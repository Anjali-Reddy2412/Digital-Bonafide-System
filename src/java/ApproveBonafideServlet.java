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

@WebServlet("/ApproveBonafideServlet")
public class ApproveBonafideServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // MySQL database credentials
    private static final String DB_URL = System.getenv("BONAFIDE_DB_URL");
    private static final String DB_USER =System.getenv("BONAFIDE_DB_USERNAME");
    private static final String DB_PASS = System.getenv("BONAFIDE_DB_PASSWORD");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String requestIdParam = request.getParameter("id"); // get request id from JSP
        if (requestIdParam == null || requestIdParam.trim().isEmpty()) {
            response.getWriter().println("Invalid Request ID");
            return;
        }

        int requestId = 0;
        try {
            requestId = Integer.parseInt(requestIdParam);
        } catch (NumberFormatException e) {
            response.getWriter().println("Invalid Request ID format");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {
            // 1️⃣ Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // 2️⃣ Establish connection
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // 3️⃣ Update the status to APPROVED
            String sql = "UPDATE student_requests SET status='APPROVED' WHERE id=?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, requestId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // Successfully approved
                response.sendRedirect("AdminDashBoard.jsp?success=approved");
            } else {
                response.getWriter().println("No request found with ID: " + requestId);
            }

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.getWriter().println("MySQL JDBC Driver not found!");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
