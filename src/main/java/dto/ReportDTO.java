package dto;

import java.math.BigDecimal;

public class ReportDTO {
    private int totalProjects;
    private int activeProjects;
    private int completedProjects;
    private int onHoldProjects;
    private BigDecimal totalBudget;

    private int totalTasks;
    private int completedTasks;
    private int inProgressTasks;
    private int pendingTasks;
    private int onHoldTasks;

    // Default Constructor
    public ReportDTO() {}

    // Parameterized Constructor
    public ReportDTO(int totalProjects, int activeProjects, int completedProjects, int onHoldProjects,
                     BigDecimal totalBudget, int totalTasks, int completedTasks, int inProgressTasks,
                     int pendingTasks, int onHoldTasks) {
        this.totalProjects = totalProjects;
        this.activeProjects = activeProjects;
        this.completedProjects = completedProjects;
        this.onHoldProjects = onHoldProjects;
        this.totalBudget = totalBudget;
        this.totalTasks = totalTasks;
        this.completedTasks = completedTasks;
        this.inProgressTasks = inProgressTasks;
        this.pendingTasks = pendingTasks;
        this.onHoldTasks = onHoldTasks;
    }

    public int getTotalProjects() { return totalProjects; }
    public void setTotalProjects(int totalProjects) { this.totalProjects = totalProjects; }

    public int getActiveProjects() { return activeProjects; }
    public void setActiveProjects(int activeProjects) { this.activeProjects = activeProjects; }

    public int getCompletedProjects() { return completedProjects; }
    public void setCompletedProjects(int completedProjects) { this.completedProjects = completedProjects; }

    public int getOnHoldProjects() { return onHoldProjects; }
    public void setOnHoldProjects(int onHoldProjects) { this.onHoldProjects = onHoldProjects; }

    public BigDecimal getTotalBudget() { return totalBudget; }
    public void setTotalBudget(BigDecimal totalBudget) { this.totalBudget = totalBudget; }

    public int getTotalTasks() { return totalTasks; }
    public void setTotalTasks(int totalTasks) { this.totalTasks = totalTasks; }

    public int getCompletedTasks() { return completedTasks; }
    public void setCompletedTasks(int completedTasks) { this.completedTasks = completedTasks; }

    public int getInProgressTasks() { return inProgressTasks; }
    public void setInProgressTasks(int inProgressTasks) { this.inProgressTasks = inProgressTasks; }

    public int getPendingTasks() { return pendingTasks; }
    public void setPendingTasks(int pendingTasks) { this.pendingTasks = pendingTasks; }

    public int getOnHoldTasks() { return onHoldTasks; }
    public void setOnHoldTasks(int onHoldTasks) { this.onHoldTasks = onHoldTasks; }
}
