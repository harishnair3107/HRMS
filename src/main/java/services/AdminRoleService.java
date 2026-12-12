package services;

import java.sql.SQLException;
import java.util.List;

import dao.AdminRoleDAO;
import dto.AdminRoleDTO;

public class AdminRoleService {

    private final AdminRoleDAO roleDAO = new AdminRoleDAO();

    public List<AdminRoleDTO> getAllRoles() throws SQLException {
        return roleDAO.getAllRoles();
    }

    public void addRole(AdminRoleDTO role) throws SQLException {

        if (role == null) {
            throw new IllegalArgumentException("Role is required");
        }

        if (role.getRoleName() == null ||
            role.getRoleName().trim().isEmpty()) {
            throw new IllegalArgumentException("Role name is required");
        }

        if (!"Active".equals(role.getStatus()) &&
            !"Inactive".equals(role.getStatus())) {
            throw new IllegalArgumentException("Invalid role status");
        }

        role.setRoleName(role.getRoleName().trim());

        roleDAO.addRole(role);
    }
}