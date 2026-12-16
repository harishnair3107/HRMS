package dto;

public class EmployeeStatusDTO {
    private final double productionHours;
    private final double overtimeHours;
    private final double breakHours;
    private final double workingHours;

    public EmployeeStatusDTO(double productionHours, double overtimeHours, double breakHours, double workingHours) {
        this.productionHours = productionHours;
        this.overtimeHours = overtimeHours;
        this.breakHours = breakHours;
        this.workingHours = workingHours;
    }
    public double getProductionHours() { return productionHours; }
    public double getOvertimeHours() { return overtimeHours; }
    public double getBreakHours() { return breakHours; }
    public double getWorkingHours() { return workingHours; }

    private double sum() { return productionHours + overtimeHours + breakHours + workingHours; }
    private int pct(double v) { return sum() == 0 ? 0 : (int) Math.round(v * 100 / sum()); }
    public int getProductionPercent() { return pct(productionHours); }
    public int getOvertimePercent() { return pct(overtimeHours); }
    public int getBreakPercent() { return pct(breakHours); }
    public int getWorkingPercent() { return pct(workingHours); }
}
