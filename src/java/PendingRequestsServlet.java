package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PendingRequestsServlet")
public class PendingRequestsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private String jdbcURL = System.getenv("BONAFIDE_DB_URL");
    private String jdbcUsername = System.getenv("BONAFIDE_DB_USERNAME");
    private String jdbcPassword = System.getenv("BONAFIDE_DB_PASSWORD");

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);

            String sql = "SELECT * FROM student_requests WHERE status='Pending'";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            request.setAttribute("pendingRequests", rs);
            RequestDispatcher rd = request.getRequestDispatcher("PendingRequest.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
