package interfaces;

import dto.ReportRowDTO;
import dto.ReportStatsDTO;
import java.util.List;

public interface IReportDAO {
	
    ReportStatsDTO getProjectReportStats();
    ReportStatsDTO getTaskReportStats();
    ReportStatsDTO getEmployeeReportStats();
    ReportStatsDTO getAttendanceReportStats();
    ReportStatsDTO getLeaveReportStats();
    ReportStatsDTO getPayslipReportStats();

    List<ReportRowDTO> getEmployeeReportList();
    List<ReportRowDTO> getAttendanceReportList();
    List<ReportRowDTO> getLeaveReportList();
    List<ReportRowDTO> getPayslipReportList();
    List<ReportRowDTO> getDailyReportList();
}
