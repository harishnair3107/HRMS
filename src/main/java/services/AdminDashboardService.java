package services;

import dao.AdminDashboardDAO;
import dto.*;
import java.sql.SQLException;
import java.util.List;

public class AdminDashboardService {
    private static final int LIST_LIMIT = 5;
    private final AdminDashboardDAO dao = new AdminDashboardDAO();

    public DashboardSummaryDTO summary() throws SQLException { return dao.getSummary(); }
    public List<DepartmentCountDTO> employeesByDepartment() throws SQLException { return dao.getEmployeesByDepartment(); }
    public EmployeeStatusDTO employeeStatus() throws SQLException { return dao.getEmployeeStatus(); }
    public AttendanceOverviewDTO attendanceOverview() throws SQLException { return dao.getAttendanceOverview(); }
    public List<DashboardEmployeeDTO> employees() throws SQLException { return dao.getEmployees(LIST_LIMIT); }
    public List<AdminDashboardProjectDTO> projects() throws SQLException { return dao.getProjects(LIST_LIMIT); }
    public TaskStatisticsDTO taskStatistics() throws SQLException { return dao.getTaskStatistics(); }
    public List<BirthdayDTO> birthdaysToday() throws SQLException { return dao.getBirthdays(0); }
    public List<BirthdayDTO> birthdaysTomorrow() throws SQLException { return dao.getBirthdays(1); }
}
