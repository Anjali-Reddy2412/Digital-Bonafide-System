//AdminLoginServlet.java
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    // Hardcoded admin credentials
    private final String ADMIN_USERNAME = System.getenv("BONAFIDE_ADMIN_USERNAME");
    private final String ADMIN_PASSWORD = System.getenv("BONAFIDE_ADMIN_PASSWORD");

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (ADMIN_USERNAME.equals(username) && ADMIN_PASSWORD.equals(password)) {
            // Login successful
            HttpSession session = request.getSession();
            session.setAttribute("adminLoggedIn", true);
            session.setAttribute("adminUser", username); // <-- add this line
            response.sendRedirect("AdminDashBoard.jsp"); 
        } else {
            // Login failed
            request.setAttribute("error", "Invalid Username or Password");
            request.getRequestDispatcher("AdminLogin.jsp").forward(request, response);
        }
    }
}