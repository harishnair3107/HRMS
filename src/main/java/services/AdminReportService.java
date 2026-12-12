package services;

import dao.ReportDAOImpl;
import dto.ReportRowDTO;
import dto.ReportStatsDTO;
import interfaces.IReportDAO;
import java.util.List;

public class AdminReportService {
    private final IReportDAO reportDAO = new ReportDAOImpl();

    public ReportStatsDTO fetchProjectStats() { return reportDAO.getProjectReportStats(); }
    public ReportStatsDTO fetchTaskStats() { return reportDAO.getTaskReportStats(); }
    public ReportStatsDTO fetchEmployeeStats() { return reportDAO.getEmployeeReportStats(); }
    public ReportStatsDTO fetchAttendanceStats() { return reportDAO.getAttendanceReportStats(); }
    public ReportStatsDTO fetchLeaveStats() { return reportDAO.getLeaveReportStats(); }
    public ReportStatsDTO fetchPayslipStats() { return reportDAO.getPayslipReportStats(); }

    public List<ReportRowDTO> fetchEmployeeReport() { return reportDAO.getEmployeeReportList(); }
    public List<ReportRowDTO> fetchAttendanceReport() { return reportDAO.getAttendanceReportList(); }
    public List<ReportRowDTO> fetchLeaveReport() { return reportDAO.getLeaveReportList(); }
    public List<ReportRowDTO> fetchPayslipReport() { return reportDAO.getPayslipReportList(); }
    public List<ReportRowDTO> fetchDailyReport() { return reportDAO.getDailyReportList(); }
}
