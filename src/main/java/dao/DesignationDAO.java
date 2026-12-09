
package dao;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.DesignationDTO;
import interfaces.IDesignation;
import utils.DBConnection;

public class DesignationDAO implements IDesignation {

    @Override
    public List<DesignationDTO> getDesignationsByDepartment(int departmentId)
            throws SQLException {

        List<DesignationDTO> designations = new ArrayList<>();

        String sql = "{CALL sp_get_designations_by_department(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, departmentId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    DesignationDTO designation = new DesignationDTO(
                        rs.getInt("DesignationId"),
                        rs.getString("Name")
                    );

                    designations.add(designation);
                }
            }
        }

        return designations;
    }
}
