package dao;

import java.sql.Connection;
import java.sql.CallableStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dto.AdminRoleDTO;
import interfaces.IRole;
import utils.DBConnection;

public class AdminRoleDAO implements IRole {

    @Override
    public List<AdminRoleDTO> getAllRoles() throws SQLException {

        List<AdminRoleDTO> roles = new ArrayList<>();

        String sql = "{CALL sp_get_all_roles()}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {

                AdminRoleDTO role = new AdminRoleDTO();

                role.setRoleId(rs.getInt("RoleId"));
                role.setRoleName(rs.getString("RoleName"));
                role.setStatus(rs.getString("Status"));
                role.setCreatedDate(rs.getString("CreatedDate"));

                roles.add(role);
            }
        }

        return roles;
    }

    @Override
    public void addRole(AdminRoleDTO role) throws SQLException {

    	String sql = "{CALL sp_add_role(?, ?, ?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, role.getRoleName());
            cs.setString(2, role.getStatus());
            cs.setString(3, role.getCreatedBy());

            cs.execute();
        }
    }
}