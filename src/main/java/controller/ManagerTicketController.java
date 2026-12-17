
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

import dto.AssignableEmployeeDTO;
import dto.TicketDTO;
import services.ManagerTicketService;

@WebServlet("/manager-tickets/*")
public class ManagerTicketController extends HttpServlet {

    private final ManagerTicketService service =
            new ManagerTicketService();

    private Integer getUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null)
            return null;

        try {
            return Integer.parseInt(
                session.getAttribute("userId").toString()
            );
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private String getRole(HttpServletRequest request) {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("role") == null)
            return "";

        return session.getAttribute("role").toString()
                .trim().toUpperCase();
    }

    private void forward(HttpServletRequest request,
                         HttpServletResponse response,
                         String page) throws ServletException, IOException {

        request.getRequestDispatcher(
            "/WEB-INF/views/" + page
        ).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        Integer managerId = getUserId(request);

        if (managerId == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String role = getRole(request);

        if (!"MANAGER".equals(role) && !"ADMIN".equals(role)) {
            response.sendError(403);
            return;
        }

        String path = request.getPathInfo();

        try {
            if (path == null || "/".equals(path) || "/list".equals(path)) {

                request.setAttribute(
                    "tickets", service.getAllTickets()
                );

                forward(request, response, "managerticket.jsp");

            } else if ("/pending".equals(path)) {

                List<TicketDTO> tickets = service.getPendingTickets();

                List<AssignableEmployeeDTO> employees =
                        service.getEmployees();

                System.out.println("Pending tickets: " + tickets.size());
                System.out.println("Assignable employees: " + employees.size());

                request.setAttribute("tickets", tickets);
                request.setAttribute("employees", employees);

                forward(request, response, "assignticket.jsp");
            }else if ("/details".equals(path)) {

                int ticketId = Integer.parseInt(
                    request.getParameter("id")
                );

                TicketDTO ticket = service.getTicket(ticketId);

                if (ticket == null) {
                    response.sendError(404);
                    return;
                }

                request.setAttribute("ticket", ticket);

                request.setAttribute(
                    "comments", service.getComments(ticketId)
                );

                request.setAttribute(
                    "resolutions", service.getResolutions(ticketId)
                );

                request.setAttribute(
                    "employees", service.getEmployees()
                );

                forward(request, response, "managerticketdetails.jsp");

            } else {
                response.sendError(404);
            }

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            forward(request, response, "managerticket.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Integer managerId = getUserId(request);

        if (managerId == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String role = getRole(request);

        if (!"MANAGER".equals(role) && !"ADMIN".equals(role)) {
            response.sendError(403);
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String path = request.getPathInfo();
        String ticketIdParam = request.getParameter("ticketId");

        try {
            String action = request.getParameter("action");

            if (action != null && !"assign".equals(action)) {
                response.sendError(400);
                return;
            }
            if (action == null && !"/pending".equals(path)) {
                response.sendError(400);
                return;
            }

            int ticketId = Integer.parseInt(ticketIdParam);

            String assignedToParam = request.getParameter("assignedTo");
            if (assignedToParam == null || assignedToParam.trim().isEmpty()) {
                assignedToParam = request.getParameter("employeeId");
            }
            int employeeId = Integer.parseInt(assignedToParam);

            String assignmentComment = request.getParameter("assignmentComment");
            if (assignmentComment == null) {
                assignmentComment = request.getParameter("comment");
            }

            TicketDTO ticket = service.getTicket(ticketId);

            if (ticket == null) {
                response.sendError(404);
                return;
            }

            service.assignTicket(
                ticketId,
                managerId,
                employeeId,
                assignmentComment
            );

            request.getSession().setAttribute(
                "ticketSuccess", "Ticket assigned successfully."
            );

            response.sendRedirect(
                request.getContextPath() +
                "/manager-tickets/details?id=" + ticketId
            );

        } catch (Exception e) {
            request.getSession().setAttribute(
                "ticketError", e.getMessage()
            );

            if ("/pending".equals(path)) {
                response.sendRedirect(
                    request.getContextPath() + "/manager-tickets/pending"
                );
            } else if (ticketIdParam != null && ticketIdParam.matches("\\d+")) {
                response.sendRedirect(
                    request.getContextPath() +
                    "/manager-tickets/details?id=" + ticketIdParam
                );
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/manager-tickets/pending"
                );
            }
        }
    }
}
