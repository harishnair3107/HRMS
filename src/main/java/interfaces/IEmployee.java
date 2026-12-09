package interfaces;

import java.sql.SQLException;
import java.util.List;

import dto.Employee;
import dto.EmployeeInsertDTO;

public interface IEmployee {
	public List<Employee> getEmployees(int limit, int offset) throws SQLException;
	public int getTotalEmployees()  throws SQLException; 
	public boolean toggleEmployeeStatus(int employeeId) throws SQLException;
	int insertEmployee(EmployeeInsertDTO employee) throws SQLException;
}
