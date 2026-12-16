package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import services.ExportService;

/**
 * One download endpoint for every page:
 *   /admin/export?type=employees|departments|designations|roles&format=pdf|xlsx
 */
@WebServlet("/admin/export")
public class ExportController extends HttpServlet {

    private final ExportService service = new ExportService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userName") == null) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        if (!"Admin".equalsIgnoreCase(String.valueOf(session.getAttribute("role")))) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String type = req.getParameter("type");
        String format = String.valueOf(req.getParameter("format")).toLowerCase();
        boolean pdf = format.equals("pdf");
        if (!pdf && !format.equals("xlsx")) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "format must be pdf or xlsx");
            return;
        }

        try {
            ExportService.Report report = service.build(type);
            if (report == null) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown export type.");
                return;
            }
            byte[] data = pdf ? service.toPdf(report) : service.toExcel(report);
            String fileName = type + "-" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd-HHmm"))
                    + (pdf ? ".pdf" : ".xlsx");

            res.setContentType(pdf ? "application/pdf"
                    : "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            res.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");
            res.setHeader("Cache-Control", "no-store");
            res.setContentLength(data.length);
            res.getOutputStream().write(data);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
