package controller;

import services.AdminDashboardService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/dashboard")
public class AdminDashBoardController extends HttpServlet {
    private final AdminDashboardService service = new AdminDashboardService();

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
        try {
            req.setAttribute("summary", service.summary());
            req.setAttribute("departments", service.employeesByDepartment());
            req.setAttribute("employeeStatus", service.employeeStatus());
            req.setAttribute("attendance", service.attendanceOverview());
            req.setAttribute("employees", service.employees());
            req.setAttribute("projects", service.projects());
            req.setAttribute("taskStats", service.taskStatistics());
            req.setAttribute("birthdaysToday", service.birthdaysToday());
            req.setAttribute("birthdaysTomorrow", service.birthdaysTomorrow());
        } catch (SQLException e) { throw new ServletException(e); }
        req.getRequestDispatcher("/WEB-INF/views/admin-dashboard.jsp").forward(req, res);
    }
}
