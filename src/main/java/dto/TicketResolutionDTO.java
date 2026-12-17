
package dto;

public class TicketResolutionDTO {
    private String resolvedByName;
    private String solution;
    private String resolutionNotes;
    private String resolvedDate;

    public String getResolvedByName() { return resolvedByName; }
    public void setResolvedByName(String v) { resolvedByName = v; }

    public String getSolution() { return solution; }
    public void setSolution(String v) { solution = v; }

    public String getResolutionNotes() { return resolutionNotes; }
    public void setResolutionNotes(String v) { resolutionNotes = v; }

    public String getResolvedDate() { return resolvedDate; }
    public void setResolvedDate(String v) { resolvedDate = v; }
}
