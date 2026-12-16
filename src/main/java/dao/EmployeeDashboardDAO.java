package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import dto.DashboardProjectDTO;
import dto.DashboardTaskDTO;
import dto.DashboardUserDTO;
import dto.NotificationDTO;
import dto.ScheduleDTO;
import dto.TodayAttendanceDTO;
import utils.DBConnection;

public class EmployeeDashboardDAO {

    // Change this one method if your connection class in utils has a different name.
    private Connection getConnection() throws SQLException {
        return DBConnection.getConnection();
    }

    public interface RowMapper<T> {
        T map(ResultSet rs) throws SQLException;
    }

    private <T> List<T> query(String sql, RowMapper<T> mapper, Object... values) throws SQLException {
        List<T> list = new ArrayList<>();
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            bind(ps, values);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapper.map(rs));
                }
            }
        }
        return list;
    }

    private int update(String sql, Object... values) throws SQLException {
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            bind(ps, values);
            return ps.executeUpdate();
        }
    }

    private static void bind(PreparedStatement ps, Object[] values) throws SQLException {
        for (int i = 0; i < values.length; i++) {
            ps.setObject(i + 1, values[i]);
        }
    }

    private static <T> T first(List<T> list) {
        return list.isEmpty() ? null : list.get(0);
    }

    // ---------------- users ----------------

    private static final String USER_SELECT =
            "SELECT u.UserId, u.DepartmentId, u.FirstName, u.LastName, u.Email, u.PhoneNumber, "
            + "u.ProfilePicture, u.ReportingManager, g.Name AS Designation, "
            + "IF(YEAR(u.DateOfJoining) <= 1, '', DATE_FORMAT(u.DateOfJoining, '%d %b %Y')) AS JoinedOn "
            + "FROM `user` u LEFT JOIN designations g ON g.DesignationId = u.DesignationtId ";

    private static final RowMapper<DashboardUserDTO> USER_MAPPER = rs -> {
        DashboardUserDTO u = new DashboardUserDTO();
        u.setUserId(rs.getInt("UserId"));
        u.setDepartmentId((Integer) rs.getObject("DepartmentId", Integer.class));
        u.setFirstName(rs.getString("FirstName"));
        u.setLastName(rs.getString("LastName"));
        u.setFullName(rs.getString("FirstName") + " " + rs.getString("LastName"));
        u.setEmail(rs.getString("Email"));
        u.setPhoneNumber(rs.getString("PhoneNumber"));
        u.setProfilePicture(rs.getString("ProfilePicture"));
        u.setReportingManager(rs.getString("ReportingManager"));
        u.setDesignation(rs.getString("Designation"));
        u.setJoinedOn(rs.getString("JoinedOn"));
        return u;
    };

    public DashboardUserDTO findUser(int userId) throws SQLException {
        return first(query(USER_SELECT + "WHERE u.UserId = ?", USER_MAPPER, userId));
    }

    public List<DashboardUserDTO> findTeam(int departmentId, int userId) throws SQLException {
        return query(USER_SELECT + "WHERE u.DepartmentId = ? AND u.UserId <> ? "
                + "AND COALESCE(u.Status, 'Active') <> 'Inactive' ORDER BY u.FirstName LIMIT 5",
                USER_MAPPER, departmentId, userId);
    }

    public DashboardUserDTO findNextBirthday(int departmentId, int userId) throws SQLException {
        return first(query(USER_SELECT + "WHERE u.DepartmentId = ? AND u.UserId <> ? "
                + "AND YEAR(u.DateOfBirth) > 1 AND COALESCE(u.Status, 'Active') <> 'Inactive' "
                + "ORDER BY MOD(DAYOFYEAR(u.DateOfBirth) - DAYOFYEAR(CURDATE()) + 366, 366) LIMIT 1",
                USER_MAPPER, departmentId, userId));
    }

    // ---------------- attendance ----------------

    public TodayAttendanceDTO findToday(int userId, java.sql.Date day) throws SQLException {
        return first(query("SELECT `Date`, CheckIn, LunchIn, LunchOut, CheckOut FROM attendance "
                + "WHERE UserId = ? AND DATE(`Date`) = ? ORDER BY AttendanceId DESC LIMIT 1", rs -> {
            TodayAttendanceDTO a = new TodayAttendanceDTO();
            a.setDate(rs.getTimestamp("Date"));
            a.setCheckIn(rs.getTimestamp("CheckIn"));
            a.setLunchIn(rs.getTimestamp("LunchIn"));
            a.setLunchOut(rs.getTimestamp("LunchOut"));
            a.setCheckOut(rs.getTimestamp("CheckOut"));
            return a;
        }, userId, day));
    }

    /* {on time, late, absent, worked days} for one year */
    public int[] attendanceCounts(int userId, int year) throws SQLException {
        return first(query("SELECT "
                + "COALESCE(SUM(Status <> 'Absent' AND COALESCE(Late, 0) = 0), 0), "
                + "COALESCE(SUM(Status <> 'Absent' AND Late > 0), 0), "
                + "COALESCE(SUM(Status = 'Absent'), 0), "
                + "COALESCE(SUM(Status IN ('Present', 'Half Day')), 0) "
                + "FROM attendance WHERE UserId = ? AND YEAR(`Date`) = ?",
                rs -> new int[] { rs.getInt(1), rs.getInt(2), rs.getInt(3), rs.getInt(4) },
                userId, year));
    }

    /* {production hours, overtime hours} between two dates, both included */
    public double[] hoursBetween(int userId, java.sql.Date from, java.sql.Date to) throws SQLException {
        return first(query("SELECT COALESCE(SUM(ProductionHours), 0), COALESCE(SUM(OvertimeHours), 0) "
                + "FROM attendance WHERE UserId = ? AND DATE(`Date`) BETWEEN ? AND ?",
                rs -> new double[] { rs.getDouble(1), rs.getDouble(2) }, userId, from, to));
    }

    public void punchIn(int userId, java.sql.Date day, Timestamp now, int lateMinutes) throws SQLException {
        update("INSERT INTO attendance (UserId, `Date`, CheckIn, WorkingHours, ProductionHours, "
                + "OvertimeHours, BreakHours, Late, Status) "
                + "SELECT ?, ?, ?, 0, 0, 0, 0, ?, 'Present' FROM DUAL WHERE NOT EXISTS "
                + "(SELECT 1 FROM attendance WHERE UserId = ? AND DATE(`Date`) = ?)",
                userId, day, now, lateMinutes, userId, day);
    }

    /* column is one of the fixed names passed by the service, never user input */
    private void stamp(String column, int userId, java.sql.Date day, Timestamp now) throws SQLException {
        update("UPDATE attendance SET " + column + " = ? WHERE UserId = ? AND DATE(`Date`) = ? "
                + "AND " + column + " IS NULL", now, userId, day);
    }

    public void startLunch(int userId, java.sql.Date day, Timestamp now) throws SQLException {
        stamp("LunchIn", userId, day, now);
    }

    public void endLunch(int userId, java.sql.Date day, Timestamp now) throws SQLException {
        stamp("LunchOut", userId, day, now);
    }

    public void punchOut(int userId, java.sql.Date day, Timestamp now, double working, double production,
            double overtime, double breakHours, String status) throws SQLException {
        update("UPDATE attendance SET CheckOut = ?, WorkingHours = ?, ProductionHours = ?, "
                + "OvertimeHours = ?, BreakHours = ?, Status = ? "
                + "WHERE UserId = ? AND DATE(`Date`) = ? AND CheckOut IS NULL",
                now, working, production, overtime, breakHours, status, userId, day);
    }

    // ---------------- leave ----------------

    /* {total, used} */
    public int[] leaveBalance(int userId) throws SQLException {
        return first(query("SELECT COALESCE(SUM(TotalLeaves), 0), COALESCE(SUM(UsedLeaves), 0) "
                + "FROM leavebalances WHERE UserId = ?",
                rs -> new int[] { rs.getInt(1), rs.getInt(2) }, userId));
    }

    public int sickLeaveDays(int userId, int year) throws SQLException {
        return first(query("SELECT COALESCE(SUM(r.NumberOfDays), 0) FROM leaverequests r "
                + "JOIN masterleavetypes t ON t.LeaveTypeId = r.LeaveTypeId "
                + "WHERE r.UserId = ? AND r.Status = 'Approved' AND t.LeaveType = 'Sick Leave' "
                + "AND YEAR(r.StartDate) = ?", rs -> rs.getInt(1), userId, year));
    }

    public String latestApprovedLeave(int userId) throws SQLException {
        return first(query("SELECT DATE_FORMAT(StartDate, '%d %b %Y') FROM leaverequests "
                + "WHERE UserId = ? AND Status = 'Approved' ORDER BY LeaveRequestId DESC LIMIT 1",
                rs -> rs.getString(1), userId));
    }

    // ---------------- projects and tasks ----------------

    public List<DashboardProjectDTO> findProjects(int userId) throws SQLException {
        String manager = "(SELECT m.ProfilePicture FROM `user` m WHERE m.FirstName = p.ManagerName "
                + "OR CONCAT(m.FirstName, ' ', m.LastName) = p.ManagerName LIMIT 1)";
        return query("SELECT p.ProjectId, p.ProjectName, p.ManagerName, p.EndDate, " + manager
                + " AS ManagerPicture, "
                + "(SELECT COUNT(*) FROM task t WHERE t.ProjectId = p.ProjectId) AS TotalTasks, "
                + "(SELECT COUNT(*) FROM task t WHERE t.ProjectId = p.ProjectId "
                + "AND t.Status = 'Completed') AS DoneTasks "
                + "FROM allprojects p JOIN projectsuser pu ON pu.ProjectsProjectId = p.ProjectId "
                + "WHERE pu.UsersUserId = ? AND p.Status = 'Active' ORDER BY p.EndDate DESC LIMIT 2", rs -> {
            DashboardProjectDTO p = new DashboardProjectDTO();
            p.setProjectId(rs.getInt("ProjectId"));
            p.setProjectName(rs.getString("ProjectName"));
            p.setManagerName(rs.getString("ManagerName"));
            p.setManagerProfilePicture(rs.getString("ManagerPicture"));
            p.setEndDate(rs.getTimestamp("EndDate"));
            p.setTotalTasks(rs.getInt("TotalTasks"));
            p.setCompletedTasks(rs.getInt("DoneTasks"));
            return p;
        }, userId);
    }

    public List<String> projectMemberPictures(int projectId) throws SQLException {
        return query("SELECT DISTINCT u.UserId, u.ProfilePicture FROM taskmember m "
                + "JOIN task t ON t.TaskId = m.TaskId JOIN `user` u ON u.UserId = m.UserId "
                + "WHERE t.ProjectId = ? LIMIT 4", rs -> rs.getString("ProfilePicture"), projectId);
    }

    public List<DashboardTaskDTO> findTasks(int userId) throws SQLException {
        return query("SELECT DISTINCT t.TaskId, t.Title, t.Status, t.Priority, t.Deadline FROM task t "
                + "JOIN taskmember m ON m.TaskId = t.TaskId WHERE m.UserId = ? "
                + "ORDER BY t.Deadline DESC LIMIT 5", rs -> {
            DashboardTaskDTO t = new DashboardTaskDTO();
            t.setTaskId(rs.getInt("TaskId"));
            t.setTitle(rs.getString("Title"));
            t.setStatus(rs.getString("Status"));
            t.setPriority(rs.getString("Priority"));
            t.setCompleted("Completed".equalsIgnoreCase(rs.getString("Status")));
            return t;
        }, userId);
    }

    public List<String> taskMemberPictures(int taskId) throws SQLException {
        return query("SELECT u.ProfilePicture FROM taskmember m JOIN `user` u ON u.UserId = m.UserId "
                + "WHERE m.TaskId = ? LIMIT 4", rs -> rs.getString(1), taskId);
    }

    // ---------------- performance, events, notifications ----------------

    public static final String[] SKILL_COLUMNS = { "CustomerExperience", "Marketing", "Management",
            "Administration", "PresentationSkills", "QualityofWork", "Efficiency", "Integrity",
            "Professionalism", "TeamWork", "CriticalThinking", "ConflictManagement", "Attendance",
            "AbilityToMeetDeadline" };

    public static class Appraisal {
        public java.util.Date date;
        public String[] levels = new String[SKILL_COLUMNS.length];
    }

    /* newest first */
    public List<Appraisal> findAppraisals(int userId) throws SQLException {
        return query("SELECT * FROM performanceappriasal WHERE UserId = ? ORDER BY AppraisalDate DESC", rs -> {
            Appraisal a = new Appraisal();
            a.date = rs.getTimestamp("AppraisalDate");
            for (int i = 0; i < SKILL_COLUMNS.length; i++) {
                a.levels[i] = rs.getString(SKILL_COLUMNS[i]);
            }
            return a;
        }, userId);
    }

    public String nextHoliday(String today) throws SQLException {
        return first(query("SELECT e.Title, e.`Date` FROM events e "
                + "JOIN eventtypes t ON t.Id = e.EventTypeId "
                + "WHERE t.Name = 'Holiday' AND e.Status = 'Active' AND e.`Date` >= ? "
                + "ORDER BY e.`Date` LIMIT 1",
                rs -> rs.getString("Title") + " (" + rs.getString("Date") + ")", today));
    }

    /* events.Date is text in yyyy-MM-dd form */
    public List<ScheduleDTO> findEvents(String from, String to) throws SQLException {
        return query("SELECT e.Title, e.`Date`, t.Name AS TypeName FROM events e "
                + "JOIN eventtypes t ON t.Id = e.EventTypeId "
                + "WHERE e.Status = 'Active' AND LEFT(e.`Date`, 10) BETWEEN ? AND ? "
                + "ORDER BY e.`Date` LIMIT 6", rs -> {
            ScheduleDTO s = new ScheduleDTO();
            s.setTitle(rs.getString("Title"));
            s.setDay(rs.getString("Date"));
            s.setType(rs.getString("TypeName"));
            return s;
        }, from, to);
    }

    private static NotificationDTO note(ResultSet rs, String title, String prefix) throws SQLException {
        NotificationDTO n = new NotificationDTO();
        n.setTitle(title);
        n.setPicture(rs.getString("Picture"));
        n.setSortDate(rs.getTimestamp("At"));
        n.setTimeText(prefix + new java.text.SimpleDateFormat("dd MMM yyyy").format(n.getSortDate()));
        return n;
    }

    public List<NotificationDTO> findNotifications(int userId, String fullName, String firstName)
            throws SQLException {
        List<NotificationDTO> list = new ArrayList<>();

        // my leave requests that were decided
        list.addAll(query("SELECT t.LeaveType, r.Status, r.StartDate AS At, u.ProfilePicture AS Picture "
                + "FROM leaverequests r JOIN masterleavetypes t ON t.LeaveTypeId = r.LeaveTypeId "
                + "JOIN `user` u ON u.UserId = r.UserId "
                + "WHERE r.UserId = ? AND r.Status <> 'Pending' ORDER BY r.LeaveRequestId DESC LIMIT 5",
                rs -> note(rs, "Your " + rs.getString("LeaveType") + " request was "
                        + rs.getString("Status"), "Leave from "), userId));

        // pending requests from people who report to me
        list.addAll(query("SELECT u.FirstName, t.LeaveType, r.StartDate AS At, u.ProfilePicture AS Picture "
                + "FROM leaverequests r JOIN masterleavetypes t ON t.LeaveTypeId = r.LeaveTypeId "
                + "JOIN `user` u ON u.UserId = r.UserId "
                + "WHERE r.Status = 'Pending' AND u.UserId <> ? AND u.ReportingManager IN (?, ?) "
                + "ORDER BY r.LeaveRequestId DESC LIMIT 5", rs -> {
            NotificationDTO n = note(rs, rs.getString("FirstName") + " requested "
                    + rs.getString("LeaveType"), "Leave from ");
            n.setActionable(true);
            return n;
        }, userId, fullName, firstName));

        list.addAll(query("SELECT k.Title, k.FilePath, k.Deadline AS At, u.ProfilePicture AS Picture "
                + "FROM task k JOIN taskmember m ON m.TaskId = k.TaskId "
                + "JOIN `user` u ON u.UserId = m.UserId "
                + "WHERE m.UserId = ? ORDER BY k.TaskId DESC LIMIT 5", rs -> {
            NotificationDTO n = note(rs, "Task assigned: " + rs.getString("Title"), "Due ");
            String path = rs.getString("FilePath");
            if (path != null && !path.isEmpty()) {
                path = path.startsWith("/") ? path.substring(1) : path;
                n.setFilePath(path);
                n.setFileName(path.substring(path.lastIndexOf('/') + 1).replaceFirst("^[0-9a-f-]{13,36}_", ""));
            }
            return n;
        }, userId));

        list.addAll(query("SELECT k.TicketTitle, k.CreatedAt AS At, u.ProfilePicture AS Picture "
                + "FROM tickets k LEFT JOIN `user` u ON u.UserId = k.AssignedBy "
                + "WHERE k.AssignedTo = ? ORDER BY k.CreatedAt DESC LIMIT 5",
                rs -> note(rs, "Ticket assigned: " + rs.getString("TicketTitle"), ""), userId));

        return list;
    }
}
