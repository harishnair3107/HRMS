package dao;

import dto.EmployeeFilterDTO;
import dto.EmployeeGridDTO;
import dto.EmployeeListDTO;
import dto.EmployeeStatsDTO;
import utils.DBConnection;
import java.sql.*;
import java.sql.Date;
import java.util.*;

public class AdminEmployeeDAO {
    public List<EmployeeGridDTO> getEmployees(int limit, int offset) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall("{call sp_get_employees(?,?)}")) {
            s.setInt(1, limit);
            s.setInt(2, offset);
            try (ResultSet r = s.executeQuery()) {
                List<EmployeeGridDTO> list = new ArrayList<>();
                while (r.next()) {
                    String joined = r.getString("joiningDate");
                    // 0001-01-01 means no joining date was saved
                    joined = joined == null || joined.startsWith("000") ? "" : joined.substring(0, 10);
                    list.add(new EmployeeGridDTO(r.getInt("employeeId"), r.getString("employeeName"),
                        r.getString("email"), r.getString("phone"), r.getString("department"),
                        r.getString("designation"), joined, r.getString("status"),
                        r.getString("profilePicture")));
                }
                return list;
            }
        }
    }

    public EmployeeStatsDTO getStats() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall("{call sp_get_employee_stats()}");
             ResultSet r = s.executeQuery()) {
            r.next();
            return new EmployeeStatsDTO(r.getInt("total"), r.getInt("active"), r.getInt("newJoiners"));
        }
    }

		
}
