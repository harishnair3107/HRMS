package services;

import java.sql.Date;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.time.DayOfWeek;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.time.temporal.TemporalAdjusters;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeSet;

import dao.EmployeeDashboardDAO;
import dao.EmployeeDashboardDAO.Appraisal;
import dto.BarSegmentDTO;
import dto.DashboardProjectDTO;
import dto.DashboardTaskDTO;
import dto.DashboardUserDTO;
import dto.NotificationDTO;
import dto.ScheduleDTO;
import dto.SkillDTO;
import dto.TodayAttendanceDTO;

public class EmployeeDashboardService {

    // Company rules. These are not in the database, so change them here.
    private static final LocalTime SHIFT_START = LocalTime.of(9, 0);
    private static final double FULL_DAY_HOURS = 9;
    private static final double HALF_DAY_BELOW = 4;

    // The progress bar labels run from 06:00 to 23:00.
    private static final int BAR_START_MINUTE = 6 * 60;
    private static final int BAR_END_MINUTE = 23 * 60;

    private static final String DEFAULT_PICTURE = "assets/img/profiles/avatar-12.jpg";

    private final EmployeeDashboardDAO dao = new EmployeeDashboardDAO();

    /* Returns the request attributes the page uses, or null if the user does not exist. */
    public Map<String, Object> load(int userId, Integer requestedYear, String schedule) throws SQLException {
        DashboardUserDTO user = dao.findUser(userId);
        if (user == null) {
            return null;
        }
        user.setProfilePicture(picture(user.getProfilePicture()));

        LocalDateTime now = LocalDateTime.now();
        LocalDate today = now.toLocalDate();
        int year = requestedYear == null ? today.getYear() : requestedYear;

        Map<String, Object> m = new LinkedHashMap<>();
        m.put("User", user);
        m.put("FirstName", user.getFirstName());
        m.put("LastName", user.getLastName());
        m.put("Name", user.getDesignation());
        m.put("ProfilePicture", user.getProfilePicture());
        m.put("PhoneNumber", user.getPhoneNumber());
        m.put("Email", user.getEmail());
        m.put("ReportOffice", user.getReportingManager());
        m.put("JoinedOn", user.getJoinedOn());

        m.put("TodayText", format(today, "dd MMM yyyy"));
        m.put("CurrentTime", now.format(DateTimeFormatter.ofPattern("hh:mm a", Locale.ENGLISH)));
        m.put("Greeting", now.getHour() < 12 ? "Good Morning" : now.getHour() < 17 ? "Good Afternoon" : "Good Evening");
        m.put("ApprovedLeaveDate", dao.latestApprovedLeave(userId));

        loadLeave(m, userId, year, today);
        loadToday(m, userId, now);
        loadTotals(m, userId, today, now);
        loadWork(m, userId);
        loadPerformance(m, userId, year, today);
        loadPeople(m, user, today);
        loadSchedule(m, schedule, today);
        loadNotifications(m, user);
        return m;
    }

    /* The single button moves through: punch in, start lunch, end lunch, punch out. */
    public void punch(int userId) throws SQLException {
        LocalDateTime now = LocalDateTime.now().withNano(0);
        Date day = Date.valueOf(now.toLocalDate());
        Timestamp stamp = Timestamp.valueOf(now);
        TodayAttendanceDTO a = dao.findToday(userId, day);

        if (a == null || a.getCheckIn() == null) {
            long late = Duration.between(SHIFT_START, now.toLocalTime()).toMinutes();
            dao.punchIn(userId, day, stamp, (int) Math.max(0, late));
        } else if (a.getCheckOut() != null) {
            return;
        } else if (a.getLunchIn() == null) {
            dao.startLunch(userId, day, stamp);
        } else if (a.getLunchOut() == null) {
            dao.endLunch(userId, day, stamp);
        } else {
            double working = hours(a.getCheckIn(), stamp);
            double breaks = hours(a.getLunchIn(), a.getLunchOut());
            double production = Math.max(0, working - breaks);
            dao.punchOut(userId, day, stamp, round(working), round(production),
                    round(Math.max(0, production - FULL_DAY_HOURS)), round(breaks),
                    production < HALF_DAY_BELOW ? "Half Day" : "Present");
        }
    }

    private void loadLeave(Map<String, Object> m, int userId, int year, LocalDate today) throws SQLException {
        int[] counts = dao.attendanceCounts(userId, year);
        int[] balance = dao.leaveBalance(userId);
        m.put("Present", counts[0]);
        m.put("Late", counts[1]);
        m.put("Absent", counts[2]);
        m.put("WorkedDays", counts[3]);
        m.put("SickLeave", dao.sickLeaveDays(userId, year));
        m.put("TotalLeaves", balance[0]);
        m.put("UsedLeaves", balance[1]);
        m.put("SelectedYear", year);
        m.put("Years", new int[] { today.getYear(), today.getYear() - 1, today.getYear() - 2 });
    }

    private void loadToday(Map<String, Object> m, int userId, LocalDateTime now) throws SQLException {
        TodayAttendanceDTO a = dao.findToday(userId, Date.valueOf(now.toLocalDate()));
        String button;
        if (a == null || a.getCheckIn() == null) {
            button = "Punch In";
        } else if (a.getCheckOut() != null) {
            button = "Attendance Completed";
        } else if (a.getLunchIn() == null) {
            button = "Start Lunch";
        } else if (a.getLunchOut() == null) {
            button = "End Lunch";
        } else {
            button = "Punch Out";
        }

        double working = 0;
        double breaks = 0;
        if (a != null && a.getCheckIn() != null) {
            java.util.Date end = a.getCheckOut() != null ? a.getCheckOut() : Timestamp.valueOf(now);
            working = hours(a.getCheckIn(), end);
            if (a.getLunchIn() != null) {
                breaks = hours(a.getLunchIn(), a.getLunchOut() != null ? a.getLunchOut() : end);
            }
        }
        double production = Math.max(0, working - breaks);

        if (a == null) {
            a = new TodayAttendanceDTO();
            a.setDate(Date.valueOf(now.toLocalDate()));
        }
        m.put("model", a);
        m.put("AttendanceStatus", button);
        m.put("WorkingFormatted", duration(working));
        m.put("ProductionFormatted", duration(production));
        m.put("BreakFormatted", duration(breaks));
        m.put("OvertimeFormatted", duration(Math.max(0, production - FULL_DAY_HOURS)));
        m.put("DayPercent", Math.min(100, Math.round(production / FULL_DAY_HOURS * 100)));
        m.put("BarSegments", bar(a, now));
    }

    private void loadTotals(Map<String, Object> m, int userId, LocalDate today, LocalDateTime now)
            throws SQLException {
        LocalDate week = today.with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));
        LocalDate month = today.withDayOfMonth(1);
        double[] day = total(userId, today, today);
        double[] thisWeek = total(userId, week, today);
        double[] lastWeek = total(userId, week.minusWeeks(1), week.minusDays(1));
        double[] thisMonth = total(userId, month, today);
        double[] lastMonth = total(userId, month.minusMonths(1), month.minusDays(1));
        double dailyAverage = thisWeek[0] / today.getDayOfWeek().getValue();

        m.put("TotalWorkingHoursToday", number(day[0]));
        m.put("TotalWorkingHoursWeek", number(thisWeek[0]));
        m.put("TotalWorkingHoursMonth", number(thisMonth[0]));
        m.put("OvertimeThisMonth", number(thisMonth[1]));
        m.put("TodayChange", change(day[0], dailyAverage));
        m.put("WeekChange", change(thisWeek[0], lastWeek[0]));
        m.put("MonthChange", change(thisMonth[0], lastMonth[0]));
        m.put("OvertimeChange", change(thisMonth[1], lastMonth[1]));
    }

    private double[] total(int userId, LocalDate from, LocalDate to) throws SQLException {
        return dao.hoursBetween(userId, Date.valueOf(from), Date.valueOf(to));
    }

    private void loadWork(Map<String, Object> m, int userId) throws SQLException {
        List<DashboardProjectDTO> projects = dao.findProjects(userId);
        for (DashboardProjectDTO p : projects) {
            p.setManagerProfilePicture(picture(p.getManagerProfilePicture()));
            p.setTaskMembers(pictures(dao.projectMemberPictures(p.getProjectId())));
        }
        m.put("Project1", projects.size() > 0 ? projects.get(0) : null);
        m.put("Project2", projects.size() > 1 ? projects.get(1) : null);

        List<DashboardTaskDTO> tasks = dao.findTasks(userId);
        for (DashboardTaskDTO t : tasks) {
            t.setTaskMembers(pictures(dao.taskMemberPictures(t.getTaskId())));
        }
        m.put("RecentTasks", tasks.isEmpty() ? null : tasks);
    }

    private void loadPerformance(Map<String, Object> m, int userId, int year, LocalDate today)
            throws SQLException {
        List<Appraisal> all = dao.findAppraisals(userId);
        TreeSet<Integer> years = new TreeSet<>(Comparator.reverseOrder());
        years.add(today.getYear());
        Appraisal selected = null;
        Appraisal previous = null;
        for (int i = 0; i < all.size(); i++) {
            int y = new Timestamp(all.get(i).date.getTime()).toLocalDateTime().getYear();
            years.add(y);
            if (selected == null && y <= year) {
                selected = all.get(i);
                previous = i + 1 < all.size() ? all.get(i + 1) : null;
            }
        }

        List<SkillDTO> skills = new ArrayList<>();
        if (selected != null) {
            String updated = new SimpleDateFormat("dd MMM yyyy", Locale.ENGLISH).format(selected.date);
            for (int i = 0; i < selected.levels.length; i++) {
                int percent = level(selected.levels[i]);
                if (percent > 0) {
                    SkillDTO s = new SkillDTO();
                    // "PresentationSkills" becomes "Presentation Skills"
                    s.setName(EmployeeDashboardDAO.SKILL_COLUMNS[i]
                            .replace("ofWork", " Of Work").replaceAll("(?<=[a-z])(?=[A-Z])", " "));
                    s.setPercent(percent);
                    s.setUpdated(updated);
                    skills.add(s);
                }
            }
            skills.sort(Comparator.comparingInt(SkillDTO::getPercent).reversed());
            if (skills.size() > 5) {
                skills = new ArrayList<>(skills.subList(0, 5));
            }
            String[] colors = { "primary", "success", "purple", "info", "dark" };
            for (int i = 0; i < skills.size(); i++) {
                skills.get(i).setColor(colors[i]);
            }
        }
        long score = score(selected);
        m.put("Skills", skills);
        m.put("PerformanceScore", score);
        m.put("PerformanceChange", previous == null ? 0 : score - score(previous));
        m.put("AppraisalYears", years);
    }

    private static int level(String value) {
        if (value == null) {
            return 0;
        }
        switch (value.trim()) {
            case "Beginner": return 25;
            case "Intermediate": return 50;
            case "Advanced": return 75;
            case "Expert / Leader": return 100;
            default: return 0;
        }
    }

    private static long score(Appraisal a) {
        if (a == null) {
            return 0;
        }
        int sum = 0;
        int count = 0;
        for (String value : a.levels) {
            if (level(value) > 0) {
                sum += level(value);
                count++;
            }
        }
        return count == 0 ? 0 : Math.round((double) sum / count);
    }

    private void loadPeople(Map<String, Object> m, DashboardUserDTO user, LocalDate today) throws SQLException {
        List<DashboardUserDTO> team = new ArrayList<>();
        DashboardUserDTO birthday = null;
        if (user.getDepartmentId() != null) {
            team = dao.findTeam(user.getDepartmentId(), user.getUserId());
            for (DashboardUserDTO u : team) {
                u.setProfilePicture(picture(u.getProfilePicture()));
            }
            birthday = dao.findNextBirthday(user.getDepartmentId(), user.getUserId());
            if (birthday != null) {
                birthday.setProfilePicture(picture(birthday.getProfilePicture()));
            }
        }
        m.put("RecentUsers", team.isEmpty() ? null : team);
        m.put("Birthday", birthday);
        m.put("NextHoliday", dao.nextHoliday(today.toString()));
    }

    private void loadSchedule(Map<String, Object> m, String schedule, LocalDate today) throws SQLException {
        LocalDate from = today;
        LocalDate to = today;
        String label = "Today";
        if ("month".equals(schedule)) {
            from = today.withDayOfMonth(1);
            to = today.with(TemporalAdjusters.lastDayOfMonth());
            label = "This Month";
        } else if ("year".equals(schedule)) {
            from = today.withDayOfYear(1);
            to = today.with(TemporalAdjusters.lastDayOfYear());
            label = "This Year";
        }
        List<ScheduleDTO> events = dao.findEvents(from.toString(), to.toString());
        String[] colors = { "primary", "secondary", "warning", "success" };
        for (int i = 0; i < events.size(); i++) {
            ScheduleDTO e = events.get(i);
            e.setColor(colors[i % colors.length]);
            e.setDay(format(LocalDate.parse(e.getDay().substring(0, 10)), "dd MMM"));
        }
        m.put("Schedule", events);
        m.put("ScheduleLabel", label);
    }

    private void loadNotifications(Map<String, Object> m, DashboardUserDTO user) throws SQLException {
        List<NotificationDTO> list = dao.findNotifications(user.getUserId(), user.getFullName(), user.getFirstName());
        // requests waiting for a decision first, then newest first
        list.sort(Comparator.comparing(NotificationDTO::isActionable).reversed()
                .thenComparing(NotificationDTO::getSortDate, Comparator.reverseOrder()));
        if (list.size() > 5) {
            list = new ArrayList<>(list.subList(0, 5));
        }
        for (NotificationDTO n : list) {
            n.setPicture(picture(n.getPicture()));
        }
        m.put("Notifications", list);
    }

    // ---------------- helpers ----------------

    private static List<BarSegmentDTO> bar(TodayAttendanceDTO a, LocalDateTime now) {
        List<BarSegmentDTO> segments = new ArrayList<>();
        if (a.getCheckIn() == null) {
            return segments;
        }
        int in = minuteOfDay(a.getCheckIn());
        int end = a.getCheckOut() != null ? minuteOfDay(a.getCheckOut()) : now.getHour() * 60 + now.getMinute();
        add(segments, "bg-white", BAR_START_MINUTE, in);
        if (a.getLunchIn() == null) {
            add(segments, "bg-success", in, end);
        } else {
            int lunchStart = minuteOfDay(a.getLunchIn());
            int lunchEnd = a.getLunchOut() != null ? minuteOfDay(a.getLunchOut()) : end;
            add(segments, "bg-success", in, lunchStart);
            add(segments, "bg-warning", lunchStart, lunchEnd);
            add(segments, "bg-success", lunchEnd, end);
        }
        return segments;
    }

    private static void add(List<BarSegmentDTO> list, String css, int from, int to) {
        int start = Math.max(from, BAR_START_MINUTE);
        int end = Math.min(to, BAR_END_MINUTE);
        if (end > start) {
            BarSegmentDTO s = new BarSegmentDTO();
            s.setCss(css);
            s.setWidth(String.format(Locale.US, "%.2f", (end - start) * 100.0 / (BAR_END_MINUTE - BAR_START_MINUTE)));
            list.add(s);
        }
    }

    private static int minuteOfDay(java.util.Date date) {
        LocalDateTime t = new Timestamp(date.getTime()).toLocalDateTime();
        return t.getHour() * 60 + t.getMinute();
    }

    private static double hours(java.util.Date from, java.util.Date to) {
        return from == null || to == null ? 0 : Math.max(0, to.getTime() - from.getTime()) / 3_600_000.0;
    }

    private static double round(double value) {
        return Math.round(value * 100) / 100.0;
    }

    private static String number(double value) {
        return String.format(Locale.US, "%.1f", value);
    }

    private static String duration(double hours) {
        long minutes = Math.round(hours * 60);
        return (minutes / 60) + "h:" + (minutes % 60) + "m";
    }

    private static long change(double current, double previous) {
        return previous == 0 ? 0 : Math.round((current - previous) / previous * 100);
    }

    private static String format(LocalDate date, String pattern) {
        return date.format(DateTimeFormatter.ofPattern(pattern, Locale.ENGLISH));
    }

    private static String picture(String path) {
        if (path == null || path.trim().isEmpty()) {
            return DEFAULT_PICTURE;
        }
        return path.startsWith("/") ? path.substring(1) : path;
    }

    private static List<String> pictures(List<String> paths) {
        List<String> result = new ArrayList<>();
        for (String p : paths) {
            result.add(picture(p));
        }
        return result;
    }
}
