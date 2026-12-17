
package services;

import dao.TicketDAO;
import dto.*;
import java.sql.SQLException;
import java.util.List;

public class EmployeeTicketService {

    private final TicketDAO dao = new TicketDAO();

    public List<TicketDTO> getMyTickets(int userId) throws SQLException {
        return dao.getRaisedTickets(userId);
    }

    public List<TicketDTO> getAssignedTickets(int userId) throws SQLException {
        return dao.getAssignedTickets(userId);
    }

    public TicketDTO getTicket(int id) throws SQLException {
        return dao.getTicketById(id);
    }

    public List<TicketCommentDTO> getComments(int id) throws SQLException {
        return dao.getComments(id);
    }

    public List<TicketResolutionDTO> getResolutions(int id) throws SQLException {
        return dao.getResolutions(id);
    }

    public int raiseTicket(int userId, String subject,
                           String description, String priority) throws Exception {

        if (subject == null || subject.trim().isEmpty())
            throw new Exception("Subject is required.");

        if (description == null || description.trim().isEmpty())
            throw new Exception("Description is required.");

        if (!"Low".equals(priority) &&
            !"Medium".equals(priority) &&
            !"High".equals(priority))
            throw new Exception("Invalid priority.");

        return dao.raiseTicket(userId, subject.trim(),
                               description.trim(), priority);
    }

    public void addComment(int ticketId, int userId, String comment)
            throws SQLException {
        if (comment == null || comment.trim().isEmpty()) {
            throw new IllegalArgumentException("Comment text is required.");
        }
        dao.addComment(ticketId, userId, comment.trim());
    }

    public void startWork(int ticketId, int userId) throws SQLException {
        dao.startWork(ticketId, userId);
    }

    public void resolveTicket(int ticketId, int userId,
                              String solution, String notes) throws SQLException {
        if (solution == null || solution.trim().isEmpty()) {
            throw new IllegalArgumentException("Solution is required.");
        }
        dao.resolveTicket(
            ticketId,
            userId,
            solution.trim(),
            notes == null ? "" : notes.trim()
        );
    }

    public void confirmTicket(int ticketId, int userId) throws SQLException {
        dao.confirmTicket(ticketId, userId);
    }

    public void reopenTicket(int ticketId, int userId, String reason)
            throws SQLException {
        if (reason == null || reason.trim().isEmpty()) {
            throw new IllegalArgumentException("Reason is required.");
        }
        dao.reopenTicket(ticketId, userId, reason.trim());
    }
}
