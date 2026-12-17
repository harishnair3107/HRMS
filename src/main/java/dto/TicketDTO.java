
package dto;

public class TicketDTO {
    private int ticketId, raisedBy, assignedTo, assignedBy;
    private String ticketNo, subject, description, priority, status;
    private String raisedByName, assignedToName, assignedByName;
    private String createdDate, assignedDate, startedDate, resolvedDate, closedDate;

    public int getTicketId() { return ticketId; }
    public void setTicketId(int v) { ticketId = v; }

    public int getRaisedBy() { return raisedBy; }
    public void setRaisedBy(int v) { raisedBy = v; }

    public int getAssignedTo() { return assignedTo; }
    public void setAssignedTo(int v) { assignedTo = v; }

    public int getAssignedBy() { return assignedBy; }
    public void setAssignedBy(int v) { assignedBy = v; }

    public String getTicketNo() { return ticketNo; }
    public void setTicketNo(String v) { ticketNo = v; }

    public String getSubject() { return subject; }
    public void setSubject(String v) { subject = v; }

    public String getDescription() { return description; }
    public void setDescription(String v) { description = v; }

    public String getPriority() { return priority; }
    public void setPriority(String v) { priority = v; }

    public String getStatus() { return status; }
    public void setStatus(String v) { status = v; }

    public String getRaisedByName() { return raisedByName; }
    public void setRaisedByName(String v) { raisedByName = v; }

    public String getAssignedToName() { return assignedToName; }
    public void setAssignedToName(String v) { assignedToName = v; }

    public String getAssignedByName() { return assignedByName; }
    public void setAssignedByName(String v) { assignedByName = v; }

    public String getCreatedDate() { return createdDate; }
    public void setCreatedDate(String v) { createdDate = v; }

    public String getAssignedDate() { return assignedDate; }
    public void setAssignedDate(String v) { assignedDate = v; }

    public String getStartedDate() { return startedDate; }
    public void setStartedDate(String v) { startedDate = v; }

    public String getResolvedDate() { return resolvedDate; }
    public void setResolvedDate(String v) { resolvedDate = v; }

    public String getClosedDate() { return closedDate; }
    public void setClosedDate(String v) { closedDate = v; }
}
