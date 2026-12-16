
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
    public List<AdminDepartmentListDTO> getAllDepartmentsList(String status)
            throws SQLException {

        if (status == null || status.trim().isEmpty()) {
            status = "All";
        }

        if (!status.equals("All")
                && !status.equals("Active")
                && !status.equals("Inactive")) {

            throw new IllegalArgumentException("Invalid department status");
        }

        return departmentDAO.getAllDepartmentsList(status);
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
    public boolean deactivateDepartment(int departmentId) throws SQLException {
        if (departmentId <= 0) {
            throw new IllegalArgumentException("Invalid department ID");
        }

        return departmentDAO.deactivateDepartment(departmentId);
    }

public void updateDepartment(int departmentId,
                             String departmentName,
                             String status) throws SQLException {

    if (departmentId <= 0) {
        throw new IllegalArgumentException("Invalid department ID");
    }

    if (departmentName == null || departmentName.trim().isEmpty()) {
        throw new IllegalArgumentException("Department name is required");
    }

    if (!"Active".equals(status) && !"Inactive".equals(status)) {
        throw new IllegalArgumentException("Invalid department status");
    }

    AdminAddDepartmentDTO department =
            new AdminAddDepartmentDTO(
                    departmentName.trim(),
                    status
            );

    departmentDAO.updateDepartment(departmentId, department);
}

}
