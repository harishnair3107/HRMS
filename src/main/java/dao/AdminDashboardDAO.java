package dao;

import dto.*;
import utils.DBConnection;
import java.sql.*;
import java.util.*;

public class AdminDashboardDAO {
    private interface Mapper<T> { T map(ResultSet r) throws SQLException; }

    private <T> List<T> query(String call, Mapper<T> mapper, Integer arg) throws SQLException {
        try (Connection c = DBConnection.getConnection(); CallableStatement s = c.prepareCall(call)) {
            if (arg != null) s.setInt(1, arg);
            try (ResultSet r = s.executeQuery()) {
                List<T> list = new ArrayList<>();
                while (r.next()) list.add(mapper.map(r));
                return list;
            }
        }
    }

    private <T> T one(String call, Mapper<T> mapper) throws SQLException {
        return query(call, mapper, null).get(0);
    }

    public DashboardSummaryDTO getSummary() throws SQLException {
        return one("{call sp_dashboard_summary()}", r -> new DashboardSummaryDTO(r.getInt("presentToday"),
            r.getInt("totalEmployees"), r.getInt("activeProjects"), r.getInt("totalProjects"),
            r.getInt("activeClients"), r.getInt("totalClients"), r.getInt("totalTasks")));
    }

    public List<DepartmentCountDTO> getEmployeesByDepartment() throws SQLException {
        return query("{call sp_dashboard_employees_by_department()}",
            r -> new DepartmentCountDTO(r.getString("departmentName"), r.getInt("employeeCount")), null);
    }

    public EmployeeStatusDTO getEmployeeStatus() throws SQLException {
        return one("{call sp_dashboard_employee_status()}", r -> new EmployeeStatusDTO(r.getDouble("productionHours"),
            r.getDouble("overtimeHours"), r.getDouble("breakHours"), r.getDouble("workingHours")));
    }

    public AttendanceOverviewDTO getAttendanceOverview() throws SQLException {
        return one("{call sp_dashboard_attendance_overview()}", r -> new AttendanceOverviewDTO(
            r.getInt("present"), r.getInt("halfDay"), r.getInt("absent")));
    }

    public List<DashboardEmployeeDTO> getEmployees(int limit) throws SQLException {
        return query("{call sp_dashboard_employees(?)}", r -> new DashboardEmployeeDTO(r.getString("fullName"),
            r.getString("profilePicture"), r.getString("departmentName")), limit);
    }

    public List<AdminDashboardProjectDTO> getProjects(int limit) throws SQLException {
        Map<Integer, List<String>> members = new HashMap<>();
        for (Object[] m : query("{call sp_dashboard_project_members(?)}",
                r -> new Object[] { r.getInt("projectId"), r.getString("profilePicture") }, limit))
            members.computeIfAbsent((Integer) m[0], k -> new ArrayList<>()).add((String) m[1]);
        return query("{call sp_dashboard_projects(?)}", r -> new AdminDashboardProjectDTO(r.getInt("projectId"),
            r.getString("projectName"), r.getString("endDate"), r.getString("priority"),
            members.getOrDefault(r.getInt("projectId"), List.of())), limit);
    }

    public TaskStatisticsDTO getTaskStatistics() throws SQLException {
        return one("{call sp_dashboard_task_statistics()}", r -> new TaskStatisticsDTO(r.getInt("totalTasks"),
            r.getInt("completed"), r.getInt("onHold"), r.getInt("inProgress"), r.getInt("pending")));
    }

    public List<BirthdayDTO> getBirthdays(int daysAhead) throws SQLException {
        return query("{call sp_dashboard_birthdays(?)}", r -> new BirthdayDTO(r.getString("fullName"),
            r.getString("profilePicture"), r.getString("designation")), daysAhead);
    }
}
