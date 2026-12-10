package interfaces;

import java.sql.SQLException;
import java.util.List;

import dto.AdminAddDepartmentDTO;
import dto.AdminDepartmentListDTO;
import dto.DepartmentDTO;

public interface IDepartment {

    public List<DepartmentDTO> getAllDepartments() throws SQLException;
    public  List<AdminDepartmentListDTO> getAllDepartmentsList() throws SQLException;
    void insertDepartment(AdminAddDepartmentDTO department) throws SQLException;

}