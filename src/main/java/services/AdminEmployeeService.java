package services;

import dao.AdminEmployeeDAO;

import dto.EmployeeGridDTO;
import dto.EmployeeStatsDTO;
import java.sql.SQLException;
import java.util.List;

import dto.EmployeeFilterDTO;
import dto.EmployeeListDTO;


public class AdminEmployeeService {
    private final AdminEmployeeDAO dao = new AdminEmployeeDAO();

    public List<EmployeeGridDTO> employees(int limit) throws SQLException { return dao.getEmployees(limit, 0); }
    public EmployeeStatsDTO stats() throws SQLException { return dao.getStats(); }

}
