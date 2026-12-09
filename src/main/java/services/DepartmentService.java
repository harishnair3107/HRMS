
package services;

import java.sql.SQLException;
import java.util.List;

import dao.DepartmentDAO;
import dto.DepartmentDTO;

public class DepartmentService {

    private final DepartmentDAO departmentDAO = new DepartmentDAO();

    public List<DepartmentDTO> getAllDepartments() throws SQLException {
        return departmentDAO.getAllDepartments();
    }
}
