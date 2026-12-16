package dto;

public class AdminDashboardProjectDTO {
    private final int projectId;
    private final String projectName;
    private final String endDate;
    private final String priority;
    private final java.util.List<String> memberPictures;

    public AdminDashboardProjectDTO(int projectId, String projectName, String endDate, String priority, java.util.List<String> memberPictures) {
        this.projectId = projectId;
        this.projectName = projectName;
        this.endDate = endDate;
        this.priority = priority;
        this.memberPictures = memberPictures;
    }
    public int getProjectId() { return projectId; }
    public String getProjectName() { return projectName; }
    public String getEndDate() { return endDate; }
    public String getPriority() { return priority; }
    public java.util.List<String> getMemberPictures() { return memberPictures; }
    public java.util.List<String> getVisibleMembers() { return memberPictures.subList(0, Math.min(3, memberPictures.size())); }
    public int getExtraMembers() { return Math.max(0, memberPictures.size() - 3); }
}
