
package services;

import java.sql.SQLException;
import java.util.List;

import dao.DesignationDAO;
import dto.DesignationDTO;

public class DesignationService {

    private final DesignationDAO designationDAO = new DesignationDAO();

    public List<DesignationDTO> getDesignationsByDepartment(int departmentId)
            throws SQLException {

        return designationDAO.getDesignationsByDepartment(departmentId);
    }
}
