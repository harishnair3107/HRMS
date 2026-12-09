
package interfaces;

import java.sql.SQLException;
import java.util.List;
import dto.DesignationDTO;

public interface IDesignation {

    List<DesignationDTO> getDesignationsByDepartment(int departmentId)
            throws SQLException;
}
