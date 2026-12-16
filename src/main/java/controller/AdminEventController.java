package controller;

import services.AdminEventService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/event")
public class AdminEventController extends HttpServlet {
    private final AdminEventService service = new AdminEventService();

    private boolean isAdmin(HttpSession s) {
        return "Admin".equalsIgnoreCase(String.valueOf(s.getAttribute("role")));
    }

    // which page is open: add (default), type or list
    private String page(HttpServletRequest req) {
        return switch (String.valueOf(req.getParameter("action"))) {
            case "type" -> "type";
            case "list" -> "list";
            default -> "add";
        };
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userName") == null) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        try {
            req.setAttribute("types", service.types());
            req.setAttribute("events", service.events());
        } catch (SQLException e) { throw new ServletException(e); }
        req.setAttribute("isAdmin", isAdmin(session));

        String view = switch (page(req)) {
            case "type" -> "adminAddEventType";
            case "list" -> "adminEventList";
            default -> "adminAddEvent";
        };
        req.getRequestDispatcher("/WEB-INF/views/" + view + ".jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || !isAdmin(session)) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        req.setCharacterEncoding("UTF-8");
        try {
            switch (String.valueOf(req.getParameter("op"))) {
                case "addType" -> service.addType(req.getParameter("name"), req.getParameter("color"));
                case "deleteType" -> service.deleteType(num(req, "id"));
                case "addEvent" -> service.addEvent(req.getParameter("title"), req.getParameter("date"), num(req, "typeId"));
                case "updateEvent" -> service.updateEvent(num(req, "id"), req.getParameter("title"),
                        req.getParameter("date"), num(req, "typeId"));
                case "toggle" -> service.toggle(num(req, "id"));
                case "deleteEvent" -> service.deleteEvent(num(req, "id"));
                default -> throw new IllegalArgumentException("Unknown action.");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        } catch (IllegalArgumentException e) {
            session.setAttribute("eventError", e.getMessage());
        }
        res.sendRedirect(req.getContextPath() + "/admin/event?action=" + page(req));
    }

    private int num(HttpServletRequest req, String name) {
        return Integer.parseInt(req.getParameter(name));
    }
}