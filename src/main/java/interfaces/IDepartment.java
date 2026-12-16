package interfaces;

import java.sql.SQLException;
import java.util.List;

import dto.AdminAddDepartmentDTO;
import dto.AdminDepartmentListDTO;
import dto.DepartmentDTO;

public interface IDepartment {

    public List<DepartmentDTO> getAllDepartments() throws SQLException;
    public  List<AdminDepartmentListDTO> getAllDepartmentsList(String status) throws SQLException;
    void insertDepartment(AdminAddDepartmentDTO department) throws SQLException;
    public boolean deactivateDepartment(int departmentId) throws SQLException;
    public void updateDepartment(int departmentId,AdminAddDepartmentDTO department)throws SQLException;
}