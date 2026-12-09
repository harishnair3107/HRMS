
package dao;

import dto.Employee;
import dto.EmployeeInsertDTO;
import interfaces.IEmployee;
import utils.DBConnection;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDao implements IEmployee{

    public List<Employee> getEmployees(int limit, int offset)
            throws SQLException {

        List<Employee> employees = new ArrayList<>();

        String sql = "{CALL sp_get_employees(?, ?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, limit);
            cs.setInt(2, offset);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    Employee emp = new Employee();

                    emp.setEmployeeId(rs.getInt("employeeId"));
                    emp.setEmployeeName(rs.getString("employeeName"));
                    emp.setEmail(rs.getString("email"));
                    emp.setPhone(rs.getString("phone"));
                    emp.setDepartment(rs.getString("department"));
                    emp.setDesignation(rs.getString("designation"));

                    Date date = rs.getDate("joiningDate");

                    if (date != null) {
                        emp.setJoiningDate(date.toLocalDate());
                    }

                    emp.setStatus(rs.getString("status"));
                    emp.setProfilePicture(
                        rs.getString("profilePicture")
                    );

                    employees.add(emp);
                }
            }
        }

        return employees;
    }

    public int getTotalEmployees() throws SQLException {

        String sql = "{CALL sp_get_total_employees()}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            if (rs.next()) {
                return rs.getInt("totalEmployees");
            }
        }

        return 0;
    }

public boolean toggleEmployeeStatus(int employeeId)
        throws SQLException {

    String sql = "{CALL sp_toggle_employee_status(?)}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql)) {

        cs.setInt(1, employeeId);

        try (ResultSet rs = cs.executeQuery()) {
            return rs.next();
        }
    }
}

public int insertEmployee(EmployeeInsertDTO employee) throws SQLException {

    String sql = "{CALL sp_add_employee(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql)) {

        cs.setString(1, employee.getFirstName());
        cs.setString(2, employee.getLastName());
        cs.setString(3, employee.getEmail());
        cs.setString(4, employee.getPassword()); // Already hashed by service
        cs.setString(5, employee.getPhoneNumber());

        LocalDate joiningDate =
                LocalDate.parse(employee.getJoiningDate());

        cs.setTimestamp(6,
                Timestamp.valueOf(joiningDate.atStartOfDay()));

        cs.setInt(7, employee.getDepartmentId());
        cs.setInt(8, employee.getDesignationId());
        cs.setString(9, employee.getAboutEmployee());
        cs.setString(10, employee.getProfilePicture());

        boolean hasResults = cs.execute();

        while (true) {
            if (hasResults) {
                try (ResultSet rs = cs.getResultSet()) {
                    if (rs != null && rs.next()) {
                        return rs.getInt("employeeId");
                    }
                }
            } else if (cs.getUpdateCount() == -1) {
                break;
            }

            hasResults = cs.getMoreResults();
        }
    }

    throw new SQLException("Employee was inserted, but ID was not returned.");
}


}
