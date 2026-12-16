
package services;

import dao.EmployeeDao;
import dto.Employee;
import dto.EmployeeFilterDTO;
import dto.EmployeeInsertDTO;
import dto.EmployeeListDTO;

import org.mindrot.jbcrypt.BCrypt;

import java.sql.SQLException;
import java.util.List;

public class EmployeeService {

    private final EmployeeDao employeeDao = new EmployeeDao();

    private static final int PAGE_SIZE = 10;

    public List<Employee> getEmployees(int page)
            throws SQLException {

        int offset = (page - 1) * PAGE_SIZE;

        return employeeDao.getEmployees(PAGE_SIZE, offset);
    }

    public int getTotalEmployees() throws SQLException {
        return employeeDao.getTotalEmployees();
    }

    public int getTotalPages(int totalEmployees) {

        return (int) Math.ceil(
            (double) totalEmployees / PAGE_SIZE
        );
    }

public boolean toggleEmployeeStatus(int employeeId)
        throws SQLException {

    if (employeeId <= 0) {
        return false;
    }

    return employeeDao.toggleEmployeeStatus(employeeId);
}
public int insertEmployee(EmployeeInsertDTO employee) throws SQLException {
     
	
	   System.out.println(">>> EmployeeService insertEmployee CALLED");
    if (employee == null) {
        throw new IllegalArgumentException("Employee details are required.");
    }

    if (employee.getFirstName() == null ||
        employee.getFirstName().trim().isEmpty()) {
        throw new IllegalArgumentException("First name is required.");
    }

    if (employee.getLastName() == null ||
        employee.getLastName().trim().isEmpty()) {
        throw new IllegalArgumentException("Last name is required.");
    }

    if (employee.getEmail() == null ||
        !employee.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
        throw new IllegalArgumentException("Enter a valid email.");
    }

    if (employee.getPassword() == null ||
    	    employee.getPassword().length() < 8) {

    	    throw new IllegalArgumentException(
    	        "Password must contain at least 8 characters."
    	    );
    	}

    if (employee.getPhoneNumber() == null ||
        !employee.getPhoneNumber().matches("[0-9]{10}")) {
        throw new IllegalArgumentException(
            "Enter a valid 10-digit phone number."
        );
    }

    if (employee.getDepartmentId() <= 0 ||
        employee.getDesignationId() <= 0) {
        throw new IllegalArgumentException(
            "Select a valid department and designation."
        );
    }

    if (employee.getJoiningDate() == null ||
        employee.getJoiningDate().trim().isEmpty()) {
        throw new IllegalArgumentException("Joining date is required.");
    }

  

 // 1. Get original password entered by admin
   

    // 3. Verify hash immediately
 // STEP 1: Get original password
    String rawPassword = employee.getPassword();

    // STEP 2: Debug password received
    System.out.println("Password length received: " + rawPassword.length());
    System.out.println("Password received correctly: " +
            rawPassword.equals("12345678"));

    // STEP 3: Generate BCrypt hash
    String hashedPassword = BCrypt.hashpw(
            rawPassword,
            BCrypt.gensalt(12)
    );

    // STEP 4: Verify hash
    System.out.println("Hash verification: " +
            BCrypt.checkpw(rawPassword, hashedPassword));

    // STEP 5: Save hash in DTO
    employee.setPassword(hashedPassword);

    // STEP 6: Insert employee into database
    int employeeId = employeeDao.insertEmployee(employee);

    System.out.println("Employee inserted with ID: " + employeeId);

    return employeeId;
}


public List<EmployeeListDTO> getFilteredEmployees(
        EmployeeFilterDTO filter, int page) throws SQLException {

    int limit = 10;
    int offset = (page - 1) * limit;

    return employeeDao.getFilteredEmployees(filter, limit, offset);
}

public int getFilteredEmployeeCount(EmployeeFilterDTO filter)
        throws SQLException {

    return employeeDao.getFilteredEmployeeCount(filter);
}

public int getFilteredTotalPages(EmployeeFilterDTO filter)
        throws SQLException {

    int total = getFilteredEmployeeCount(filter);
    return (int) Math.ceil(total / 10.0);
}

public List<String> getDesignationOptions() throws SQLException {
    return employeeDao.getDesignationOptions();
}

public int getEmployeeCountByStatus(String status) throws SQLException {

    EmployeeFilterDTO filter = new EmployeeFilterDTO();

    filter.setFromDate(null);
    filter.setToDate(null);
    filter.setDesignation("");
    filter.setStatus(status);
    filter.setSort("");

    return employeeDao.getFilteredEmployeeCount(filter);
}

public int getNewJoinersCount() throws SQLException {

    EmployeeFilterDTO filter = new EmployeeFilterDTO();

    filter.setFromDate(null);
    filter.setToDate(null);
    filter.setDesignation("");
    filter.setStatus("");
    filter.setSort("last7");

    return employeeDao.getFilteredEmployeeCount(filter);
}


}
