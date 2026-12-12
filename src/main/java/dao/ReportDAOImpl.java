package dao;

import dto.ReportRowDTO;
import dto.ReportStatsDTO;
import interfaces.IReportDAO;
import utils.DBConnection;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ReportDAOImpl implements IReportDAO {

    @Override
    public ReportStatsDTO getProjectReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
        		
             CallableStatement cs = con.prepareCall("{CALL sp_GetProjectReportStats()}");
             ResultSet rs = cs.executeQuery()) {
        	
            if (rs.next()) {
                dto.setTotalProjects(rs.getInt("TotalProjects"));
                dto.setActiveProjects(rs.getInt("ActiveProjects"));
                dto.setCompletedProjects(rs.getInt("CompletedProjects"));
                dto.setOnHoldProjects(rs.getInt("OnHoldProjects"));
                dto.setTotalBudget(rs.getBigDecimal("TotalBudget"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public ReportStatsDTO getTaskReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetTaskReportStats()}");
             ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                dto.setTotalTasks(rs.getInt("TotalTasks"));
                dto.setCompletedTasks(rs.getInt("CompletedTasks"));
                dto.setInProgressTasks(rs.getInt("InProgressTasks"));
                dto.setPendingTasks(rs.getInt("PendingTasks"));
                dto.setOnHoldTasks(rs.getInt("OnHoldTasks"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public ReportStatsDTO getEmployeeReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetEmployeeReportStats()}");
             ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                dto.setTotalEmployees(rs.getInt("TotalEmployees"));
                dto.setActiveEmployees(rs.getInt("ActiveEmployees"));
                dto.setInactiveEmployees(rs.getInt("InactiveEmployees"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public ReportStatsDTO getAttendanceReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetAttendanceReportStats()}");
             ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                dto.setTotalRecords(rs.getInt("TotalRecords"));
                dto.setPresentCount(rs.getInt("PresentCount"));
                dto.setAbsentCount(rs.getInt("AbsentCount"));
                dto.setHalfDayCount(rs.getInt("HalfDayCount"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public ReportStatsDTO getLeaveReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetLeaveReportStats()}");
             ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                dto.setTotalLeaves(rs.getInt("TotalLeaves"));
                dto.setApprovedLeaves(rs.getInt("ApprovedLeaves"));
                dto.setPendingLeaves(rs.getInt("PendingLeaves"));
                dto.setRejectedLeaves(rs.getInt("RejectedLeaves"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public ReportStatsDTO getPayslipReportStats() {
        ReportStatsDTO dto = new ReportStatsDTO();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetPayslipReportStats()}");
             ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                dto.setTotalPayslips(rs.getInt("TotalPayslips"));
                dto.setTotalGrossSalary(rs.getBigDecimal("TotalGrossSalary"));
                dto.setTotalNetSalary(rs.getBigDecimal("TotalNetSalary"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return dto;
    }

    @Override
    public List<ReportRowDTO> getEmployeeReportList() {
        List<ReportRowDTO> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetEmployeeReportList()}");
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                ReportRowDTO r = new ReportRowDTO();
                r.setId(rs.getInt("UserId"));
                r.setEmployeeName(rs.getString("EmployeeName"));
                r.setEmail(rs.getString("Email"));
                r.setPhone(rs.getString("PhoneNumber"));
                r.setDepartmentName(rs.getString("DepartmentName"));
                r.setDesignationName(rs.getString("DesignationName"));
                r.setRoleName(rs.getString("RoleName"));
                r.setDate(rs.getTimestamp("DateOfJoining"));
                r.setStatus(rs.getString("Status"));
                list.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<ReportRowDTO> getAttendanceReportList() {
        List<ReportRowDTO> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetAttendanceReportList()}");
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                ReportRowDTO r = new ReportRowDTO();
                r.setId(rs.getInt("AttendanceId"));
                r.setEmployeeName(rs.getString("EmployeeName"));
                r.setDate(rs.getTimestamp("Date"));
                r.setCheckIn(rs.getTimestamp("CheckIn"));
                r.setCheckOut(rs.getTimestamp("CheckOut"));
                r.setWorkingHours(rs.getBigDecimal("WorkingHours"));
                r.setOvertimeHours(rs.getBigDecimal("OvertimeHours"));
                r.setLateMinutes(rs.getInt("Late"));
                r.setStatus(rs.getString("Status"));
                list.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<ReportRowDTO> getLeaveReportList() {
        List<ReportRowDTO> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetLeaveReportList()}");
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                ReportRowDTO r = new ReportRowDTO();
                r.setId(rs.getInt("LeaveRequestId"));
                r.setEmployeeName(rs.getString("EmployeeName"));
                r.setLeaveType(rs.getString("LeaveType"));
                r.setStartDate(rs.getTimestamp("StartDate"));
                r.setEndDate(rs.getTimestamp("EndDate"));
                r.setNumberOfDays(rs.getInt("NumberOfDays"));
                r.setReason(rs.getString("Reason"));
                r.setApprovedBy(rs.getString("ApprovedBy"));
                r.setStatus(rs.getString("Status"));
                list.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<ReportRowDTO> getPayslipReportList() {
        List<ReportRowDTO> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetPayslipReportList()}");
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                ReportRowDTO r = new ReportRowDTO();
                r.setId(rs.getInt("PayslipId"));
                r.setEmployeeName(rs.getString("EmployeeName"));
                r.setEmail(rs.getString("Email"));
                r.setMonth(rs.getString("Month"));
                r.setYear(rs.getInt("Year"));
                r.setTotalSalary(rs.getBigDecimal("TotalSalary"));
                r.setNetSalary(rs.getBigDecimal("NetSalary"));
                r.setDate(rs.getTimestamp("GeneratedOn"));
                r.setPayslipPath(rs.getString("PayslipPath"));
                list.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<ReportRowDTO> getDailyReportList() {
        List<ReportRowDTO> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall("{CALL sp_GetDailyReportList()}");
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                ReportRowDTO r = new ReportRowDTO();
                r.setId(rs.getInt("AttendanceId"));
                r.setEmployeeName(rs.getString("EmployeeName"));
                r.setDepartmentName(rs.getString("DepartmentName"));
                r.setDate(rs.getTimestamp("Date"));
                r.setCheckIn(rs.getTimestamp("CheckIn"));
                r.setCheckOut(rs.getTimestamp("CheckOut"));
                r.setWorkingHours(rs.getBigDecimal("WorkingHours"));
                r.setStatus(rs.getString("Status"));
                list.add(r);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
