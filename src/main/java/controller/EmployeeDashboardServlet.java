package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import services.EmployeeDashboardService;

@WebServlet("/employee/dashboard")
public class EmployeeDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Set these to your real paths.
    private static final String VIEW = "/WEB-INF/views/employee-dashboard.jsp";
    private static final String LOGIN = "/index.jsp";

    private final EmployeeDashboardService service = new EmployeeDashboardService();

    private Integer getLoggedInUserId(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            return null;
        }

        String role = (String) session.getAttribute("role");

        if (role == null || !(role.equalsIgnoreCase("EMPLOYEE") || role.equalsIgnoreCase("MANAGER"))) {
            return null;
        }

        try {
            return Integer.parseInt(
                session.getAttribute("userId").toString()
            );
        } catch (NumberFormatException e) {
            return null;
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Integer userId = getLoggedInUserId(request);
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + LOGIN);
            return;
        }

        Integer year = null;
        try {
            year = Integer.valueOf(request.getParameter("year"));
        } catch (NumberFormatException e) {
            // no year chosen
        }

        try {
            Map<String, Object> data = service.load(userId, year, request.getParameter("schedule"));
            if (data == null) {
                response.sendRedirect(request.getContextPath() + LOGIN);
                return;
            }
            data.forEach(request::setAttribute);
        } catch (SQLException e) {
            throw new ServletException("Could not load the dashboard", e);
        }

        request.getRequestDispatcher(VIEW).forward(request, response);
    }

    /* The punch button. */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Integer userId = getLoggedInUserId(request);
        if (userId == null) {
            response.sendRedirect(request.getContextPath() + LOGIN);
            return;
        }

        try {
            service.punch(userId);
        } catch (SQLException e) {
            throw new ServletException("Could not save attendance", e);
        }

        response.sendRedirect(request.getContextPath() + "/employee/dashboard");
    }
}
