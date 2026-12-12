
package services;

import java.sql.SQLException;
import java.util.List;

import dao.DesignationDAO;
import dto.AdminAddDesignationDTO;
import dto.AdminDesignationListDTO;
import dto.DesignationDTO;

public class DesignationService {

    private final DesignationDAO designationDAO = new DesignationDAO();

    public List<DesignationDTO> getDesignationsByDepartment(int departmentId)
            throws SQLException {

        return designationDAO.getDesignationsByDepartment(departmentId);
    }
    public List<AdminDesignationListDTO> getAllDesignationsForAdmin()
            throws SQLException {

        return designationDAO.getAllDesignationsForAdmin();
    }
    public void addDesignation(AdminAddDesignationDTO designation)
            throws SQLException {

        if (designation == null) {
            throw new IllegalArgumentException("Designation is required");
        }

        if (designation.getDepartmentId() <= 0) {
            throw new IllegalArgumentException("Please select a department");
        }

        if (designation.getName() == null ||
            designation.getName().trim().isEmpty()) {
            throw new IllegalArgumentException("Designation name is required");
        }

        if (!"Active".equalsIgnoreCase(designation.getStatus()) &&
            !"Inactive".equalsIgnoreCase(designation.getStatus())) {
            throw new IllegalArgumentException("Invalid designation status");
        }

        if (designation.getCreatedBy() == null ||
            designation.getCreatedBy().trim().isEmpty()) {
            throw new IllegalArgumentException("Creator information is required");
        }

        designation.setName(designation.getName().trim());

        designationDAO.addDesignation(designation);
    }
}
