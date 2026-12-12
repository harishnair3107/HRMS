package dto;

import java.sql.Timestamp;

public class TaskDTO {
    private int taskId;
    private int projectId;
    private String projectName;
    private String title;
    private String description;
    private String status;
    private String priority;
    private String filePath;
    private Timestamp deadline;
    private int percentage;

    // Default Constructor
    public TaskDTO() {}

    // Parameterized Constructor
    public TaskDTO(int taskId, int projectId, String projectName, String title, String description,
                   String status, String priority, String filePath, Timestamp deadline, int percentage) {
        this.taskId = taskId;
        this.projectId = projectId;
        this.projectName = projectName;
        this.title = title;
        this.description = description;
        this.status = status;
        this.priority = priority;
        this.filePath = filePath;
        this.deadline = deadline;
        this.percentage = percentage;
    }

    public int getTaskId() { return taskId; }
    public void setTaskId(int taskId) { this.taskId = taskId; }

    public int getProjectId() { return projectId; }
    public void setProjectId(int projectId) { this.projectId = projectId; }

    public String getProjectName() { return projectName; }
    public void setProjectName(String projectName) { this.projectName = projectName; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }

    public Timestamp getDeadline() { return deadline; }
    public void setDeadline(Timestamp deadline) { this.deadline = deadline; }

    public int getPercentage() { return percentage; }
    public void setPercentage(int percentage) { this.percentage = percentage; }
}
