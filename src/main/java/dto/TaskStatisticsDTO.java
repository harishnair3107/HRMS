package dto;

public class TaskStatisticsDTO {
    private final int totalTasks;
    private final int completed;
    private final int onHold;
    private final int inProgress;
    private final int pending;

    public TaskStatisticsDTO(int totalTasks, int completed, int onHold, int inProgress, int pending) {
        this.totalTasks = totalTasks;
        this.completed = completed;
        this.onHold = onHold;
        this.inProgress = inProgress;
        this.pending = pending;
    }
    public int getTotalTasks() { return totalTasks; }
    public int getCompleted() { return completed; }
    public int getOnHold() { return onHold; }
    public int getInProgress() { return inProgress; }
    public int getPending() { return pending; }
    private static int pct(int part, int total) { return total == 0 ? 0 : Math.round(part * 100f / total); }
    public int getCompletedPercent() { return pct(completed, totalTasks); }
    public int getOnHoldPercent() { return pct(onHold, totalTasks); }
    public int getInProgressPercent() { return pct(inProgress, totalTasks); }
    public int getPendingPercent() { return pct(pending, totalTasks); }
}
