
package dao;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.AdminAddDepartmentDTO;
import dto.AdminDepartmentListDTO;
import dto.DepartmentDTO;
import interfaces.IDepartment;
import utils.DBConnection;

public class DepartmentDAO implements IDepartment {

    @Override
    public List<DepartmentDTO> getAllDepartments() throws SQLException {

        List<DepartmentDTO> departments = new ArrayList<>();

        String sql = "{CALL sp_get_active_departments()}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {

                DepartmentDTO department = new DepartmentDTO(
                    rs.getInt("DepartmentId"),
                    rs.getString("Name")
                );

                departments.add(department);
            }
        }

        return departments;
    }
    
    public List<AdminDepartmentListDTO> getAllDepartmentsList(String status)
            throws SQLException {

        List<AdminDepartmentListDTO> departments = new ArrayList<>();

        String sql = "{CALL sp_get_all_departments_status(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, status);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminDepartmentListDTO department =
                            new AdminDepartmentListDTO();

                    department.setDepartmentId(
                        rs.getInt("DepartmentId")
                    );

                    department.setName(
                        rs.getString("Name")
                    );

                    department.setEmployeeCount(
                        rs.getInt("EmployeeCount")
                    );

                    department.setStatus(
                        rs.getString("Status")
                    );

                    departments.add(department);
                }
            }
        }

        return departments;
    }
    @Override
    public void insertDepartment(AdminAddDepartmentDTO department)
            throws SQLException {

        String sql = "{CALL sp_add_department(?, ?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, department.getDepartmentName());
            cs.setString(2, department.getStatus());

            cs.execute();
        }
    }
    
    public boolean deactivateDepartment(int departmentId) throws SQLException {
        String sql = "{CALL sp_deactivate_department(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, departmentId);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("affectedRows") > 0;
                }
            }
        }

        return false;
    }

public void updateDepartment(int departmentId,
                             AdminAddDepartmentDTO department)
        throws SQLException {

    String sql = "{CALL sp_update_department(?, ?, ?)}";

    try (Connection con = DBConnection.getConnection();
         CallableStatement cs = con.prepareCall(sql)) {

        cs.setInt(1, departmentId);
        cs.setString(2, department.getDepartmentName());
        cs.setString(3, department.getStatus());

        cs.execute();
    }
}

}
