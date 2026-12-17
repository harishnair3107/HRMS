
package dto;

public class TicketCommentDTO {
    private int commentId;
    private int commentBy;
    private String commenterName;
    private String commentText;
    private String commentDate;

    public int getCommentId() { return commentId; }
    public void setCommentId(int v) { commentId = v; }

    public int getCommentBy() { return commentBy; }
    public void setCommentBy(int v) { commentBy = v; }

    public String getCommenterName() { return commenterName; }
    public void setCommenterName(String v) { commenterName = v; }

    public String getCommentText() { return commentText; }
    public void setCommentText(String v) { commentText = v; }

    public String getCommentDate() { return commentDate; }
    public void setCommentDate(String v) { commentDate = v; }
}
