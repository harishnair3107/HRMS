package interfaces;

import java.sql.SQLException;
import java.util.List;
import dto.AdminRoleDTO;

public interface IRole {

    List<AdminRoleDTO> getAllRoles() throws SQLException;

    void addRole(AdminRoleDTO role) throws SQLException;
}