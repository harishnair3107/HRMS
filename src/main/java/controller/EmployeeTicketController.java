
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

import dto.TicketDTO;
import services.EmployeeTicketService;

@WebServlet("/employee-tickets/*")
public class EmployeeTicketController extends HttpServlet {

    private final EmployeeTicketService service =
            new EmployeeTicketService();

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

    private void checkAccess(HttpServletRequest request,
                             HttpServletResponse response) throws IOException {

        Integer userId = getUserId(request);

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String role = getRole(request);

        if (!"EMPLOYEE".equals(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
        }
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

        Integer userId = getUserId(request);

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        if (!"EMPLOYEE".equals(getRole(request))) {
            response.sendError(403);
            return;
        }

        String path = request.getPathInfo();

        try {
            if (path == null || "/".equals(path) || "/list".equals(path)) {

                request.setAttribute(
                    "tickets", service.getMyTickets(userId)
                );
                request.setAttribute(
                    "assignedTickets", service.getAssignedTickets(userId)
                );
                request.setAttribute("listType", "all");

                forward(request, response, "ticket.jsp");

            } else if ("/assigned".equals(path)) {

                request.setAttribute(
                    "assignedTickets", service.getAssignedTickets(userId)
                );

                request.setAttribute("listType", "assigned");

                forward(request, response, "ticket.jsp");

            } else if ("/details".equals(path)) {

                int ticketId = Integer.parseInt(
                    request.getParameter("id")
                );

                TicketDTO ticket = service.getTicket(ticketId);

                if (ticket == null ||
                    (ticket.getRaisedBy() != userId &&
                     ticket.getAssignedTo() != userId)) {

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

                forward(request, response, "ticketdetails.jsp");

            } else {
                response.sendError(404);
            }

        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
            forward(request, response, "ticket.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Integer userId = getUserId(request);

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        if (!"EMPLOYEE".equals(getRole(request))) {
            response.sendError(403);
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String ticketIdParam = request.getParameter("ticketId");

        try {
            if ("raise".equals(action)) {

                service.raiseTicket(
                    userId,
                    request.getParameter("subject"),
                    request.getParameter("description"),
                    request.getParameter("priority")
                );

                request.getSession().setAttribute(
                    "ticketSuccess", "Ticket raised successfully."
                );

                response.sendRedirect(
                    request.getContextPath() + "/employee-tickets/list"
                );
                return;
            }

            int ticketId = Integer.parseInt(ticketIdParam);

            TicketDTO ticket = service.getTicket(ticketId);

            if (ticket == null ||
                (ticket.getRaisedBy() != userId &&
                 ticket.getAssignedTo() != userId)) {

                response.sendError(403);
                return;
            }

            switch (action == null ? "" : action) {

                case "comment":
                    service.addComment(
                        ticketId, userId,
                        request.getParameter("commentText")
                    );
                    request.getSession().setAttribute(
                        "ticketSuccess", "Comment added successfully."
                    );
                    break;

                case "start":
                    service.startWork(ticketId, userId);
                    request.getSession().setAttribute(
                        "ticketSuccess", "Work started on ticket."
                    );
                    break;

                case "resolve":
                    String notes = request.getParameter("resolutionNotes");
                    if (notes == null) {
                        notes = request.getParameter("notes");
                    }
                    service.resolveTicket(
                        ticketId,
                        userId,
                        request.getParameter("solution"),
                        notes
                    );
                    request.getSession().setAttribute(
                        "ticketSuccess", "Ticket resolved successfully."
                    );
                    break;

                case "confirm":
                    service.confirmTicket(ticketId, userId);
                    request.getSession().setAttribute(
                        "ticketSuccess", "Ticket closed successfully."
                    );
                    break;

                case "reopen":
                    service.reopenTicket(
                        ticketId, userId,
                        request.getParameter("reason")
                    );
                    request.getSession().setAttribute(
                        "ticketSuccess", "Ticket reopened successfully."
                    );
                    break;

                default:
                    response.sendError(400);
                    return;
            }

            response.sendRedirect(
                request.getContextPath() +
                "/employee-tickets/details?id=" + ticketId
            );

        } catch (Exception e) {
            request.getSession().setAttribute(
                "ticketError", e.getMessage()
            );

            if (!"raise".equals(action) && ticketIdParam != null && ticketIdParam.matches("\\d+")) {
                response.sendRedirect(
                    request.getContextPath() +
                    "/employee-tickets/details?id=" + ticketIdParam
                );
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/employee-tickets/list"
                );
            }
        }
    }
}
