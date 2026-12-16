package controller;

import services.AdminEmployeeService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/employee-grid")
public class AdminEmployeeGridController extends HttpServlet {
    private final AdminEmployeeService service = new AdminEmployeeService();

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
        int limit = 12;
        try { limit = Math.max(12, Math.min(1000, Integer.parseInt(req.getParameter("limit")))); }
        catch (NumberFormatException ignored) { }
        try {
            req.setAttribute("employees", service.employees(limit));
            req.setAttribute("stats", service.stats());
        } catch (SQLException e) { throw new ServletException(e); }
        req.setAttribute("limit", limit);
        req.getRequestDispatcher("/WEB-INF/views/adminEmployeeGrid.jsp").forward(req, res);
    }
}
