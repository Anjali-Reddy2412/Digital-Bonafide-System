package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

@WebServlet("/DownloadBonafideServlet")
public class DownloadBonafideServlet extends HttpServlet {

    private static final String DB_URL = System.getenv("BONAFIDE_DB_URL");
    private static final String DB_USER = System.getenv("BONAFIDE_DB_USERNAME");
    private static final String DB_PASS = System.getenv("BONAFIDE_DB_USERNAME");

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        if (id == null) {
            response.getWriter().println("Invalid request");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String rollNo = "", studentName = "", fatherName = "", branch = "", studyYear = "", purpose = "";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            // Get student request
            ps = con.prepareStatement("SELECT roll_no, purpose FROM student_requests WHERE id=?");
            ps.setInt(1, Integer.parseInt(id));
            rs = ps.executeQuery();
            if (rs.next()) {
                rollNo = rs.getString("roll_no");
                purpose = rs.getString("purpose");
            } else {
                response.getWriter().println("Request not found");
                return;
            }
            rs.close();
            ps.close();

            // Get student details
            ps = con.prepareStatement("SELECT * FROM student_master WHERE roll_no=?");
            ps.setString(1, rollNo);
            rs = ps.executeQuery();
            if (rs.next()) {
                studentName = rs.getString("name");
                fatherName = rs.getString("father_name");
                branch = rs.getString("branch");
                studyYear = rs.getString("study_year");
            } else {
                response.getWriter().println("Student not found");
                return;
            }

            // Set response for PDF
            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=Bonafide_" + rollNo + ".pdf");

            // Create PDF
            Document document = new Document(PageSize.A4, 50, 50, 50, 50);
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // Fonts
            Font titleFont = new Font(Font.HELVETICA, 18, Font.BOLD);
            Font subTitleFont = new Font(Font.HELVETICA, 14, Font.NORMAL);
            Font bodyFont = new Font(Font.HELVETICA, 12, Font.NORMAL);
            Font boldFont = new Font(Font.HELVETICA, 12, Font.BOLD);

            // Headings
            Paragraph collegeName = new Paragraph("KU College of Engineering and Technology", titleFont);
            collegeName.setAlignment(Element.ALIGN_CENTER);
            document.add(collegeName);

            Paragraph uniName = new Paragraph("Kakatiya University, Warangal – 506009", subTitleFont);
            uniName.setAlignment(Element.ALIGN_CENTER);
            document.add(uniName);

            document.add(Chunk.NEWLINE);

            Paragraph certificateTitle = new Paragraph("BONAFIDE CERTIFICATE", titleFont);
            certificateTitle.setAlignment(Element.ALIGN_CENTER);
            document.add(certificateTitle);

            document.add(Chunk.NEWLINE);

            // Body paragraph
            Paragraph body = new Paragraph();
            body.setAlignment(Element.ALIGN_JUSTIFIED);
            body.setLeading(18); // line spacing

            body.add(new Chunk("This is to certify that Mr./Ms. ", bodyFont));
            body.add(new Chunk(studentName, boldFont));
            body.add(new Chunk(", S/O or D/O Mr. ", bodyFont));
            body.add(new Chunk(fatherName, boldFont));
            body.add(new Chunk(", bearing Roll No ", bodyFont));
            body.add(new Chunk(rollNo, boldFont));
            body.add(new Chunk(", is a student of ", bodyFont));
            body.add(new Chunk(studyYear + " year", boldFont));
            body.add(new Chunk(" in the branch of ", bodyFont));
            body.add(new Chunk(branch, boldFont));
            body.add(new Chunk(". This certificate is issued for the purpose of ", bodyFont));
            body.add(new Chunk(purpose + ".", boldFont));

            document.add(body);

            document.add(Chunk.NEWLINE);
            document.add(Chunk.NEWLINE);

            // Add stamp image above principal signature
            String stampPath = getServletContext().getRealPath("/Images/Stamp.jpg");
            Image stamp = Image.getInstance(stampPath);
            stamp.scaleToFit(120, 120);   // scale
            stamp.setAlignment(Element.ALIGN_RIGHT);
            stamp.setSpacingAfter(10f);
            document.add(stamp);

            // Principal signature
            Paragraph signature = new Paragraph("_____________________", bodyFont);
            signature.setAlignment(Element.ALIGN_RIGHT);
            document.add(signature);

            Paragraph principal = new Paragraph("Principal", bodyFont);
            principal.setAlignment(Element.ALIGN_RIGHT);
            document.add(principal);

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if(rs != null) rs.close(); } catch(Exception e){}
            try { if(ps != null) ps.close(); } catch(Exception e){}
            try { if(con != null) con.close(); } catch(Exception e){}
        }
    }
}
