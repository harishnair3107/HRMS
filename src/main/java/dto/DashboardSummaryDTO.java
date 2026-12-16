package dto;

public class DashboardSummaryDTO {
    private final int presentToday;
    private final int totalEmployees;
    private final int activeProjects;
    private final int totalProjects;
    private final int activeClients;
    private final int totalClients;
    private final int totalTasks;

    public DashboardSummaryDTO(int presentToday, int totalEmployees, int activeProjects, int totalProjects, int activeClients, int totalClients, int totalTasks) {
        this.presentToday = presentToday;
        this.totalEmployees = totalEmployees;
        this.activeProjects = activeProjects;
        this.totalProjects = totalProjects;
        this.activeClients = activeClients;
        this.totalClients = totalClients;
        this.totalTasks = totalTasks;
    }
    public int getPresentToday() { return presentToday; }
    public int getTotalEmployees() { return totalEmployees; }
    public int getActiveProjects() { return activeProjects; }
    public int getTotalProjects() { return totalProjects; }
    public int getActiveClients() { return activeClients; }
    public int getTotalClients() { return totalClients; }
    public int getTotalTasks() { return totalTasks; }
}
