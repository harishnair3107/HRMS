package interfaces;

import java.sql.SQLException;
import java.util.List;

import dto.DepartmentDTO;

public interface IDepartment {

    public List<DepartmentDTO> getAllDepartments() throws SQLException;

}