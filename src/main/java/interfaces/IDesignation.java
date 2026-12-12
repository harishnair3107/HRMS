
package interfaces;

import java.sql.SQLException;
import java.util.List;

import dto.AdminAddDesignationDTO;
import dto.AdminDesignationListDTO;
import dto.DesignationDTO;

public interface IDesignation {

    List<DesignationDTO> getDesignationsByDepartment(int departmentId)
            throws SQLException;
    public List<AdminDesignationListDTO> getAllDesignationsForAdmin()
            throws SQLException;
    void addDesignation(AdminAddDesignationDTO designation)
            throws SQLException;
}
