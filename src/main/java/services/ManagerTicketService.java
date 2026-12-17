
package services;

import dao.TicketDAO;
import dto.*;
import java.sql.SQLException;
import java.util.List;

public class ManagerTicketService {

    private final TicketDAO dao = new TicketDAO();

    // Get all manager tickets
    public List<TicketDTO> getAllTickets() throws SQLException {
        return dao.getManagerTickets("all");
    }

    // Get pending and reopened tickets
    public List<TicketDTO> getPendingTickets() throws SQLException {
        return dao.getManagerTickets("pending");
    }

    // Get assignable active employees
    public List<AssignableEmployeeDTO> getEmployees() throws SQLException {
        return dao.getAssignableEmployees();
    }

    // Get ticket details
    public TicketDTO getTicket(int ticketId) throws SQLException {
        return dao.getTicketById(ticketId);
    }

    // Get ticket comments
    public List<TicketCommentDTO> getComments(int ticketId)
            throws SQLException {
        return dao.getComments(ticketId);
    }

    // Get ticket resolutions
    public List<TicketResolutionDTO> getResolutions(int ticketId)
            throws SQLException {
        return dao.getResolutions(ticketId);
    }

    // Assign ticket to employee
    public void assignTicket(
            int ticketId,
            int managerId,
            int employeeId,
            String comment
    ) throws SQLException {

        if (ticketId <= 0 || managerId <= 0 || employeeId <= 0) {
            throw new IllegalArgumentException("Invalid ticket or employee details.");
        }

        dao.assignTicket(
            ticketId,
            managerId,
            employeeId,
            comment == null ? "" : comment.trim()
        );
    }
}
