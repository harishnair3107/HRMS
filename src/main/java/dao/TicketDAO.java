
package dao;

import java.sql.*;
import java.util.*;

import dto.*;
import utils.DBConnection;

public class TicketDAO {

    private Connection getConnection() throws SQLException {
        return DBConnection.getConnection();
    }

    private TicketDTO mapTicket(ResultSet rs) throws SQLException {
        TicketDTO t = new TicketDTO();

        t.setTicketId(rs.getInt("ticketId"));
        t.setTicketNo(rs.getString("ticketNo"));
        t.setSubject(rs.getString("subject"));
        t.setDescription(rs.getString("description"));
        t.setPriority(rs.getString("priority"));
        t.setStatus(rs.getString("status"));

        t.setRaisedBy(rs.getInt("raisedBy"));
        t.setRaisedByName(rs.getString("raisedByName"));

        t.setAssignedTo(rs.getInt("assignedTo"));
        t.setAssignedToName(rs.getString("assignedToName"));

        t.setAssignedBy(rs.getInt("assignedBy"));
        t.setAssignedByName(rs.getString("assignedByName"));

        t.setCreatedDate(rs.getString("createdDate"));
        t.setAssignedDate(rs.getString("assignedDate"));
        t.setStartedDate(rs.getString("startedDate"));
        t.setResolvedDate(rs.getString("resolvedDate"));
        t.setClosedDate(rs.getString("closedDate"));

        return t;
    }

    private List<TicketDTO> getTicketList(String procedure, int id, String filter)
            throws SQLException {

        List<TicketDTO> tickets = new ArrayList<>();

        try (Connection con = getConnection();
             CallableStatement cs = con.prepareCall(procedure)) {

            if (filter != null) {
                cs.setString(1, filter);
            } else {
                cs.setInt(1, id);
            }

            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    tickets.add(mapTicket(rs));
                }
            }
        }

        return tickets;
    }

    public List<TicketDTO> getRaisedTickets(int userId) throws SQLException {
        return getTicketList("{CALL sp_ticket_list_raised(?)}", userId, null);
    }

    public List<TicketDTO> getAssignedTickets(int userId) throws SQLException {
        return getTicketList("{CALL sp_ticket_list_assigned(?)}", userId, null);
    }

    public List<TicketDTO> getManagerTickets(String filter) throws SQLException {
        return getTicketList("{CALL sp_ticket_list_manager(?)}", 0, filter);
    }

    public TicketDTO getTicketById(int ticketId) throws SQLException {

        try (Connection con = getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_ticket_get(?)}")) {

            cs.setInt(1, ticketId);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    return mapTicket(rs);
                }
            }
        }

        return null;
    }

    public List<TicketCommentDTO> getComments(int ticketId) throws SQLException {

        List<TicketCommentDTO> list = new ArrayList<>();

        try (Connection con = getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_ticket_comments(?)}")) {

            cs.setInt(1, ticketId);

            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    TicketCommentDTO c = new TicketCommentDTO();

                    c.setCommentId(rs.getInt("commentId"));
                    c.setCommentBy(rs.getInt("commentBy"));
                    c.setCommenterName(rs.getString("commenterName"));
                    c.setCommentText(rs.getString("commentText"));
                    c.setCommentDate(rs.getString("commentDate"));

                    list.add(c);
                }
            }
        }

        return list;
    }

    public List<TicketResolutionDTO> getResolutions(int ticketId) throws SQLException {

        List<TicketResolutionDTO> list = new ArrayList<>();
        String sql = "SELECT CONCAT_WS(' ', u.FirstName, u.LastName) AS resolvedByName, "
                   + "r.Solution AS solution, "
                   + "COALESCE(r.ResolutionNotes, '') AS resolutionNotes, "
                   + "COALESCE(DATE_FORMAT(r.ResolvedDate, '%d %b %Y %h:%i %p'), '') AS resolvedDate "
                   + "FROM ticketresolution r "
                   + "INNER JOIN `user` u ON u.UserId = r.ResolvedBy "
                   + "WHERE r.TicketId = ? "
                   + "ORDER BY r.ResolutionId DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, ticketId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    TicketResolutionDTO r = new TicketResolutionDTO();

                    r.setResolvedByName(rs.getString("resolvedByName"));
                    r.setSolution(rs.getString("solution"));
                    r.setResolutionNotes(rs.getString("resolutionNotes"));
                    r.setResolvedDate(rs.getString("resolvedDate"));

                    list.add(r);
                }
            }
        }

        return list;
    }

    public List<AssignableEmployeeDTO> getAssignableEmployees() throws SQLException {

        List<AssignableEmployeeDTO> list = new ArrayList<>();

        try (Connection con = getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_ticket_assignable_employees()}");
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {
                AssignableEmployeeDTO e = new AssignableEmployeeDTO();

                e.setUserId(rs.getInt("userId"));
                e.setName(rs.getString("name"));
                e.setDesignation(rs.getString("designation"));

                list.add(e);
            }
        }

        return list;
    }

    public int raiseTicket(int userId, String subject,
                           String description, String priority) throws SQLException {

        try (Connection con = getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_ticket_raise(?,?,?,?)}")) {

            cs.setInt(1, userId);
            cs.setString(2, subject);
            cs.setString(3, description);
            cs.setString(4, priority);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("ticketId");
                }
            }
        }

        return 0;
    }

    public void assignTicket(int ticketId, int managerId,
                             int employeeId, String comment) throws SQLException {

        String checkSql = "SELECT Status FROM ticket WHERE TicketId = ?";
        String updateSql = "UPDATE ticket SET AssignedTo = ?, AssignedBy = ?, "
                         + "Status = 'Assigned', AssignedDate = NOW() "
                         + "WHERE TicketId = ?";
        String historySql = "INSERT INTO tickethistory (TicketId, OldStatus, NewStatus, ChangedBy, Remarks) "
                          + "VALUES (?, ?, 'Assigned', ?, ?)";
        String commentSql = "INSERT INTO ticketcomment (TicketId, CommentBy, CommentText) VALUES (?, ?, ?)";

        try (Connection con = getConnection()) {
            con.setAutoCommit(false);
            try {
                String oldStatus;
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, ticketId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Ticket not found.");
                        }
                        oldStatus = rs.getString("Status");
                    }
                }

                if (!"Open".equals(oldStatus) && !"Reopened".equals(oldStatus)) {
                    throw new SQLException("Only Open or Reopened tickets can be assigned.");
                }

                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, employeeId);
                    ps.setInt(2, managerId);
                    ps.setInt(3, ticketId);
                    ps.executeUpdate();
                }

                String trimmedComment = comment == null ? "" : comment.trim();
                String remarks = trimmedComment.isEmpty() ? "Ticket assigned" : trimmedComment;

                try (PreparedStatement ps = con.prepareStatement(historySql)) {
                    ps.setInt(1, ticketId);
                    ps.setString(2, oldStatus);
                    ps.setInt(3, managerId);
                    ps.setString(4, remarks);
                    ps.executeUpdate();
                }

                if (!trimmedComment.isEmpty()) {
                    try (PreparedStatement ps = con.prepareStatement(commentSql)) {
                        ps.setInt(1, ticketId);
                        ps.setInt(2, managerId);
                        ps.setString(3, trimmedComment);
                        ps.executeUpdate();
                    }
                }

                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    public void addComment(int ticketId, int userId, String comment) throws SQLException {
        String sql = "INSERT INTO ticketcomment (TicketId, CommentBy, CommentText) VALUES (?, ?, ?)";
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, ticketId);
            ps.setInt(2, userId);
            ps.setString(3, comment);
            ps.executeUpdate();
        }
    }

    public void startWork(int ticketId, int userId) throws SQLException {
        String checkSql = "SELECT Status, COALESCE(AssignedTo, 0) AS AssignedTo FROM ticket WHERE TicketId = ?";
        String updateSql = "UPDATE ticket SET Status = 'In Progress', StartedDate = COALESCE(StartedDate, NOW()) WHERE TicketId = ?";
        String historySql = "INSERT INTO tickethistory (TicketId, OldStatus, NewStatus, ChangedBy, Remarks) "
                          + "VALUES (?, ?, 'In Progress', ?, 'Work started')";

        try (Connection con = getConnection()) {
            con.setAutoCommit(false);
            try {
                String oldStatus;
                int assignedTo;
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, ticketId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Ticket not found.");
                        }
                        oldStatus = rs.getString("Status");
                        assignedTo = rs.getInt("AssignedTo");
                    }
                }

                if (assignedTo != userId) {
                    throw new SQLException("You are not assigned to this ticket.");
                }
                if (!"Assigned".equals(oldStatus) && !"Reopened".equals(oldStatus)) {
                    throw new SQLException("Work can only be started on Assigned or Reopened tickets.");
                }

                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, ticketId);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = con.prepareStatement(historySql)) {
                    ps.setInt(1, ticketId);
                    ps.setString(2, oldStatus);
                    ps.setInt(3, userId);
                    ps.executeUpdate();
                }

                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    public void resolveTicket(int ticketId, int userId,
                              String solution, String notes) throws SQLException {

        String checkSql = "SELECT Status, COALESCE(AssignedTo, 0) AS AssignedTo FROM ticket WHERE TicketId = ?";
        String updateSql = "UPDATE ticket SET Status = 'Resolved', ResolvedDate = NOW() WHERE TicketId = ?";
        String resSql = "INSERT INTO ticketresolution (TicketId, ResolvedBy, Solution, ResolutionNotes) VALUES (?, ?, ?, ?)";
        String historySql = "INSERT INTO tickethistory (TicketId, OldStatus, NewStatus, ChangedBy, Remarks) "
                          + "VALUES (?, ?, 'Resolved', ?, 'Ticket resolved')";

        try (Connection con = getConnection()) {
            con.setAutoCommit(false);
            try {
                String oldStatus;
                int assignedTo;
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, ticketId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Ticket not found.");
                        }
                        oldStatus = rs.getString("Status");
                        assignedTo = rs.getInt("AssignedTo");
                    }
                }

                if (assignedTo != userId) {
                    throw new SQLException("You are not assigned to this ticket.");
                }
                if (!"In Progress".equals(oldStatus)) {
                    throw new SQLException("Only In Progress tickets can be resolved.");
                }

                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, ticketId);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = con.prepareStatement(resSql)) {
                    ps.setInt(1, ticketId);
                    ps.setInt(2, userId);
                    ps.setString(3, solution);
                    ps.setString(4, notes == null ? "" : notes);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = con.prepareStatement(historySql)) {
                    ps.setInt(1, ticketId);
                    ps.setString(2, oldStatus);
                    ps.setInt(3, userId);
                    ps.executeUpdate();
                }

                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    public void confirmTicket(int ticketId, int userId) throws SQLException {
        String checkSql = "SELECT Status, RaisedBy FROM ticket WHERE TicketId = ?";
        String updateSql = "UPDATE ticket SET Status = 'Closed', ClosedDate = NOW() WHERE TicketId = ?";
        String historySql = "INSERT INTO tickethistory (TicketId, OldStatus, NewStatus, ChangedBy, Remarks) "
                          + "VALUES (?, ?, 'Closed', ?, 'Solution accepted and ticket closed')";

        try (Connection con = getConnection()) {
            con.setAutoCommit(false);
            try {
                String oldStatus;
                int raisedBy;
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, ticketId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Ticket not found.");
                        }
                        oldStatus = rs.getString("Status");
                        raisedBy = rs.getInt("RaisedBy");
                    }
                }

                if (raisedBy != userId) {
                    throw new SQLException("Only the ticket creator can confirm and close this ticket.");
                }
                if (!"Resolved".equals(oldStatus)) {
                    throw new SQLException("Only Resolved tickets can be closed.");
                }

                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, ticketId);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = con.prepareStatement(historySql)) {
                    ps.setInt(1, ticketId);
                    ps.setString(2, oldStatus);
                    ps.setInt(3, userId);
                    ps.executeUpdate();
                }

                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    public void reopenTicket(int ticketId, int userId, String reason) throws SQLException {
        String checkSql = "SELECT Status, RaisedBy FROM ticket WHERE TicketId = ?";
        String updateSql = "UPDATE ticket SET Status = 'Reopened' WHERE TicketId = ?";
        String commentSql = "INSERT INTO ticketcomment (TicketId, CommentBy, CommentText) VALUES (?, ?, ?)";
        String historySql = "INSERT INTO tickethistory (TicketId, OldStatus, NewStatus, ChangedBy, Remarks) "
                          + "VALUES (?, ?, 'Reopened', ?, ?)";

        try (Connection con = getConnection()) {
            con.setAutoCommit(false);
            try {
                String oldStatus;
                int raisedBy;
                try (PreparedStatement ps = con.prepareStatement(checkSql)) {
                    ps.setInt(1, ticketId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            throw new SQLException("Ticket not found.");
                        }
                        oldStatus = rs.getString("Status");
                        raisedBy = rs.getInt("RaisedBy");
                    }
                }

                if (raisedBy != userId) {
                    throw new SQLException("Only the ticket creator can reopen this ticket.");
                }
                if (!"Resolved".equals(oldStatus)) {
                    throw new SQLException("Only Resolved tickets can be reopened.");
                }

                try (PreparedStatement ps = con.prepareStatement(updateSql)) {
                    ps.setInt(1, ticketId);
                    ps.executeUpdate();
                }

                String trimmedReason = reason == null ? "" : reason.trim();
                if (!trimmedReason.isEmpty()) {
                    try (PreparedStatement ps = con.prepareStatement(commentSql)) {
                        ps.setInt(1, ticketId);
                        ps.setInt(2, userId);
                        ps.setString(3, "Reopened: " + trimmedReason);
                        ps.executeUpdate();
                    }
                }

                try (PreparedStatement ps = con.prepareStatement(historySql)) {
                    ps.setInt(1, ticketId);
                    ps.setString(2, oldStatus);
                    ps.setInt(3, userId);
                    ps.setString(4, trimmedReason.isEmpty() ? "Ticket reopened" : trimmedReason);
                    ps.executeUpdate();
                }

                con.commit();
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }
}
