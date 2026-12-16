package dto;

import java.util.Date;
import java.util.ArrayList;
import java.util.List;

public class DashboardProjectDTO {

    private int projectId;
    private String projectName;
    private String managerName;
    private String managerProfilePicture;
    private Date endDate;
    private int completedTasks;
    private int totalTasks;
    private List<String> taskMembers = new ArrayList<>();

    public int getProjectId() {
        return projectId;
    }

    public void setProjectId(int projectId) {
        this.projectId = projectId;
    }

    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    public String getManagerName() {
        return managerName;
    }

    public void setManagerName(String managerName) {
        this.managerName = managerName;
    }

    public String getManagerProfilePicture() {
        return managerProfilePicture;
    }

    public void setManagerProfilePicture(String managerProfilePicture) {
        this.managerProfilePicture = managerProfilePicture;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public int getCompletedTasks() {
        return completedTasks;
    }

    public void setCompletedTasks(int completedTasks) {
        this.completedTasks = completedTasks;
    }

    public int getTotalTasks() {
        return totalTasks;
    }

    public void setTotalTasks(int totalTasks) {
        this.totalTasks = totalTasks;
    }

    public List<String> getTaskMembers() {
        return taskMembers;
    }

    public void setTaskMembers(List<String> taskMembers) {
        this.taskMembers = taskMembers;
    }
}
