
package dao;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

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
}
