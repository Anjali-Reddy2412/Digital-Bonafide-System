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

@WebServlet("/RejectRequestServlet")
public class RejectRequestServlet extends HttpServlet {

    private static final String DB_URL =System.getenv("BONAFIDE_DB_URL");
    private static final String DB_USER = System.getenv("BONAFIDE_DB_USERNAME");
    private static final String DB_PASS = System.getenv("BONAFIDE_DB_PASSWORD");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String requestId = request.getParameter("id");

        if (requestId == null || requestId.trim().isEmpty()) {
            response.sendRedirect("PendingRequest.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // ✅ FIXED: Use correct column name `id`
            String sql = "UPDATE student_requests SET status = 'REJECTED' WHERE id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(requestId));

            int rows = ps.executeUpdate();  // this should now be 1
            System.out.println("Rows updated: " + rows);

            ps.close();
            con.close();

            response.sendRedirect("PendingRequest.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("PendingRequest.jsp");
        }
    }
}
