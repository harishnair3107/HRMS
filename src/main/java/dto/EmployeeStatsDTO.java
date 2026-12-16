package dto;

public class EmployeeStatsDTO {
    private final int total, active, newJoiners;

    public EmployeeStatsDTO(int total, int active, int newJoiners) {
        this.total = total; this.active = active; this.newJoiners = newJoiners;
    }
    public int getTotal() { return total; }
    public int getActive() { return active; }
    public int getInactive() { return total - active; }
    public int getNewJoiners() { return newJoiners; }
}
