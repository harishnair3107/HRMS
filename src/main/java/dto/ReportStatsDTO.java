package dto;

import java.math.BigDecimal;

public class ReportStatsDTO {
    // Project Stats
    private int totalProjects, activeProjects, completedProjects, onHoldProjects;
    private BigDecimal totalBudget;

    // Task Stats
    private int totalTasks, completedTasks, inProgressTasks, pendingTasks, onHoldTasks;

    // Employee Stats
    private int totalEmployees, activeEmployees, inactiveEmployees;

    // Attendance Stats
    private int totalRecords, presentCount, absentCount, halfDayCount;

    // Leave Stats
    private int totalLeaves, approvedLeaves, pendingLeaves, rejectedLeaves;

    // Payslip Stats
    private int totalPayslips;
    private BigDecimal totalGrossSalary, totalNetSalary;

    // Getters & Setters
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

    public int getTotalEmployees() { return totalEmployees; }
    public void setTotalEmployees(int totalEmployees) { this.totalEmployees = totalEmployees; }
    public int getActiveEmployees() { return activeEmployees; }
    public void setActiveEmployees(int activeEmployees) { this.activeEmployees = activeEmployees; }
    public int getInactiveEmployees() { return inactiveEmployees; }
    public void setInactiveEmployees(int inactiveEmployees) { this.inactiveEmployees = inactiveEmployees; }

    public int getTotalRecords() { return totalRecords; }
    public void setTotalRecords(int totalRecords) { this.totalRecords = totalRecords; }
    public int getPresentCount() { return presentCount; }
    public void setPresentCount(int presentCount) { this.presentCount = presentCount; }
    public int getAbsentCount() { return absentCount; }
    public void setAbsentCount(int absentCount) { this.absentCount = absentCount; }
    public int getHalfDayCount() { return halfDayCount; }
    public void setHalfDayCount(int halfDayCount) { this.halfDayCount = halfDayCount; }

    public int getTotalLeaves() { return totalLeaves; }
    public void setTotalLeaves(int totalLeaves) { this.totalLeaves = totalLeaves; }
    public int getApprovedLeaves() { return approvedLeaves; }
    public void setApprovedLeaves(int approvedLeaves) { this.approvedLeaves = approvedLeaves; }
    public int getPendingLeaves() { return pendingLeaves; }
    public void setPendingLeaves(int pendingLeaves) { this.pendingLeaves = pendingLeaves; }
    public int getRejectedLeaves() { return rejectedLeaves; }
    public void setRejectedLeaves(int rejectedLeaves) { this.rejectedLeaves = rejectedLeaves; }

    public int getTotalPayslips() { return totalPayslips; }
    public void setTotalPayslips(int totalPayslips) { this.totalPayslips = totalPayslips; }
    public BigDecimal getTotalGrossSalary() { return totalGrossSalary; }
    public void setTotalGrossSalary(BigDecimal totalGrossSalary) { this.totalGrossSalary = totalGrossSalary; }
    public BigDecimal getTotalNetSalary() { return totalNetSalary; }
    public void setTotalNetSalary(BigDecimal totalNetSalary) { this.totalNetSalary = totalNetSalary; }
}
