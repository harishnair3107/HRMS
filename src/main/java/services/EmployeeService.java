
package services;

import dao.EmployeeDao;
import dto.Employee;
import dto.EmployeeInsertDTO;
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

  

    employee.setPassword(
        BCrypt.hashpw(employee.getPassword(), BCrypt.gensalt(12))
    );

    EmployeeDao employeeDAO = new EmployeeDao();

    return employeeDAO.insertEmployee(employee);
}

}
