package dto;

import java.util.ArrayList;
import java.util.List;

public class DashboardTaskDTO {

    private int taskId;
    private String title;
    private String status;
    private String priority;
    private boolean completed;
    private List<String> taskMembers = new ArrayList<>();

    public int getTaskId() {
        return taskId;
    }

    public void setTaskId(int taskId) {
        this.taskId = taskId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public boolean isCompleted() {
        return completed;
    }

    public void setCompleted(boolean completed) {
        this.completed = completed;
    }

    public List<String> getTaskMembers() {
        return taskMembers;
    }

    public void setTaskMembers(List<String> taskMembers) {
        this.taskMembers = taskMembers;
    }
}
