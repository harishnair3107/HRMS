
package dao;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.AdminAddDesignationDTO;
import dto.AdminDesignationListDTO;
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
    
    public List<AdminDesignationListDTO> getAllDesignationsForAdmin()
            throws SQLException {

        List<AdminDesignationListDTO> designations = new ArrayList<>();

        String sql = "{CALL sp_get_all_designations_for_admin()}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {

                AdminDesignationListDTO designation =
                        new AdminDesignationListDTO(
                            rs.getInt("DesignationId"),
                            rs.getString("DesignationName"),
                            rs.getString("DepartmentName"),
                            rs.getInt("EmployeeCount"),
                            rs.getString("Status")
                        );

                designations.add(designation);
            }
        }

        return designations;
    }
   
    public void addDesignation(AdminAddDesignationDTO designation)
            throws SQLException {

        String sql = "{CALL sp_add_designation(?, ?, ?, ?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, designation.getDepartmentId());
            cs.setString(2, designation.getName());
            cs.setString(3, designation.getStatus());
            cs.setString(4, designation.getCreatedBy());

            cs.execute();
        }
    }
}
