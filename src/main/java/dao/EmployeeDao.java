
package dao;

import dto.Employee;
import dto.EmployeeFilterDTO;
import dto.EmployeeInsertDTO;
import dto.EmployeeListDTO;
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
public void setEmployeeFilterParameters( CallableStatement cs,EmployeeFilterDTO filter) throws SQLException {
	
    if (filter.getFromDate() == null) {
        cs.setNull(1, Types.DATE);
    } else {
        cs.setDate(1, Date.valueOf(filter.getFromDate()));
    }

    if (filter.getToDate() == null) {
        cs.setNull(2, Types.DATE);
    } else {
        cs.setDate(2, Date.valueOf(filter.getToDate()));
    }

    cs.setString(3, filter.getDesignation());
    cs.setString(4, filter.getStatus());
    cs.setString(5, filter.getSort());
}

public int getFilteredEmployeeCount(EmployeeFilterDTO filter)
        throws SQLException {

    String sql = "{CALL sp_employee_count(?, ?, ?, ?, ?)}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql)) {

        setEmployeeFilterParameters(cs, filter);

        try (ResultSet rs = cs.executeQuery()) {
            if (rs.next()) {
                return rs.getInt("total");
            }
        }
    }

    return 0;
}

public List<EmployeeListDTO> getFilteredEmployees(
        EmployeeFilterDTO filter, int limit, int offset)
        throws SQLException {

    List<EmployeeListDTO> employees = new ArrayList<>();

    String sql = "{CALL sp_employee_list(?, ?, ?, ?, ?, ?, ?)}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql)) {

        setEmployeeFilterParameters(cs, filter);
        cs.setInt(6, limit);
        cs.setInt(7, offset);

        try (ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {

                EmployeeListDTO emp = new EmployeeListDTO();

                emp.setEmployeeId(rs.getInt("employeeId"));
                emp.setFirstName(rs.getString("firstName"));
                emp.setLastName(rs.getString("lastName"));
                emp.setEmployeeName(rs.getString("employeeName"));
                emp.setEmail(rs.getString("email"));
                emp.setPhone(rs.getString("phone"));
                emp.setDepartmentId(rs.getInt("departmentId"));
                emp.setDepartment(rs.getString("department"));
                emp.setDesignationId(rs.getInt("designationId"));
                emp.setDesignation(rs.getString("designation"));
                emp.setJoiningDate(rs.getString("joiningDate"));
                emp.setStatus(rs.getString("status"));
                emp.setProfilePicture(rs.getString("profilePicture"));
                emp.setAbout(rs.getString("about"));

                employees.add(emp);
            }
        }
    }

    return employees;
}

public List<String> getDesignationOptions() throws SQLException {

    List<String> designations = new ArrayList<>();

    String sql = "{CALL sp_employee_designation_options()}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql);
         ResultSet rs = cs.executeQuery()) {

        while (rs.next()) {
            designations.add(rs.getString("name"));
        }
    }

    return designations;
}
 public List<String> getDepartmentActive() throws SQLException{
	 List<String> departments = new ArrayList<>();
	 String sql="{call sp_departments_active()}";
	 try (Connection con = DBConnection.getConnection();
	         CallableStatement cs = con.prepareCall(sql);
	         ResultSet rs = cs.executeQuery()) {

	        while (rs.next()) {
	            departments.add(rs.getString("Name"));
	        }
	    }
	 return departments;
 }






}
