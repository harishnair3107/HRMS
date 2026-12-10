
package services;

import java.sql.SQLException;
import java.util.List;

import dao.DepartmentDAO;
import dto.AdminAddDepartmentDTO;
import dto.AdminDepartmentListDTO;
import dto.DepartmentDTO;

public class DepartmentService {

    private final DepartmentDAO departmentDAO = new DepartmentDAO();
   

    public List<DepartmentDTO> getAllDepartments() throws SQLException {
        return departmentDAO.getAllDepartments();
    }
    public List<AdminDepartmentListDTO> getAllDepartmentsList()
            throws SQLException {

        return departmentDAO.getAllDepartmentsList();
    }
    public void addDepartment(AdminAddDepartmentDTO department)
            throws SQLException {

        if (department == null) {
            throw new IllegalArgumentException("Department is required");
        }

        String name = department.getDepartmentName();
        String status = department.getStatus();

        if (name == null || name.trim().isEmpty()) {
            throw new IllegalArgumentException(
                "Department name is required"
            );
        }

        if (!"Active".equals(status) && !"Inactive".equals(status)) {
            throw new IllegalArgumentException(
                "Invalid department status"
            );
        }

        department.setDepartmentName(name.trim());

        departmentDAO.insertDepartment(department);
    }
}
