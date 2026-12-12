
package dao;

import dto.ProjectDTO;
import dto.UserDTO;
import interfaces.IProjectDAO;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProjectDAOImpl implements IProjectDAO {

    @Override
    public int insertProject(ProjectDTO p, String[] memberIds) {

        int newProjectId = 0;

        String sql = "{CALL sp_InsertProject(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setString(1, p.getProjectName());
            cs.setString(2, p.getClientName());
            cs.setString(3, p.getDescription());
            cs.setTimestamp(4, p.getStartDate());
            cs.setTimestamp(5, p.getEndDate());
            cs.setString(6, p.getPriority());
            cs.setBigDecimal(7, p.getProjectValue());
            cs.setString(8, p.getPriceType());
            cs.setString(9, p.getFilePath());
            cs.setString(10, p.getLogoPath());
            cs.setString(11, p.getStatus());
            cs.setString(12, p.getManagerName());

            cs.registerOutParameter(13, Types.INTEGER);

            cs.execute();

            newProjectId = cs.getInt(13);

            // Assign selected team members
            if (newProjectId > 0 && memberIds != null) {

                try (CallableStatement csMember =
                        conn.prepareCall("{CALL sp_AssignProjectMember(?, ?)}")) {

                    for (String uid : memberIds) {
                        csMember.setInt(1, newProjectId);
                        csMember.setInt(2, Integer.parseInt(uid));
                        csMember.addBatch();
                    }

                    csMember.executeBatch();
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return newProjectId;
    }

    @Override
    public List<ProjectDTO> getAllProjects() {

        List<ProjectDTO> list = new ArrayList<>();

        String sql = "{CALL sp_GetAllProjects()}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {
                list.add(mapRowToDTO(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public ProjectDTO getProjectById(int id) {

        ProjectDTO p = null;

        String sql = "{CALL sp_GetProjectById(?)}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setInt(1, id);

            try (ResultSet rs = cs.executeQuery()) {
                if (rs.next()) {
                    p = mapRowToDTO(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return p;
    }

    @Override
    public List<UserDTO> getProjectMembers(int projectId) {

        List<UserDTO> members = new ArrayList<>();

        String sql = "{CALL sp_GetProjectMembers(?)}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setInt(1, projectId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    UserDTO u = new UserDTO();

                    u.setUserId(rs.getInt("UserId"));
                    u.setFirstName(rs.getString("FirstName"));
                    u.setLastName(rs.getString("LastName"));
                    u.setEmail(rs.getString("Email"));
                    u.setProfilePicture(rs.getString("ProfilePicture"));

                    members.add(u);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return members;
    }

    @Override
    public boolean updateProject(ProjectDTO p) {

        String sql = "{CALL sp_UpdateProject(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setInt(1, p.getProjectId());
            cs.setString(2, p.getProjectName());
            cs.setString(3, p.getClientName());
            cs.setString(4, p.getDescription());
            cs.setTimestamp(5, p.getStartDate());
            cs.setTimestamp(6, p.getEndDate());
            cs.setString(7, p.getPriority());
            cs.setBigDecimal(8, p.getProjectValue());
            cs.setString(9, p.getPriceType());
            cs.setString(10, p.getStatus());
            cs.setString(11, p.getManagerName());

            return cs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteProject(int id) {

        String sql = "{CALL sp_DeleteProject(?)}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setInt(1, id);

            return cs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<UserDTO> getAllUsers() {

        List<UserDTO> users = new ArrayList<>();

        String sql = "{CALL sp_GetAllUsers()}";

        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {

            while (rs.next()) {

                UserDTO u = new UserDTO();

                u.setUserId(rs.getInt("UserId"));
                u.setFirstName(rs.getString("FirstName"));
                u.setLastName(rs.getString("LastName"));
                u.setEmail(rs.getString("Email"));

                users.add(u);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return users;
    }

    private ProjectDTO mapRowToDTO(ResultSet rs) throws SQLException {

        ProjectDTO p = new ProjectDTO();

        p.setProjectId(rs.getInt("ProjectId"));
        p.setProjectName(rs.getString("ProjectName"));
        p.setClientName(rs.getString("ClientName"));
        p.setDescription(rs.getString("Description"));
        p.setStartDate(rs.getTimestamp("StartDate"));
        p.setEndDate(rs.getTimestamp("EndDate"));
        p.setPriority(rs.getString("Priority"));
        p.setProjectValue(rs.getBigDecimal("ProjectValue"));
        p.setPriceType(rs.getString("PriceType"));
        p.setFilePath(rs.getString("FilePath"));
        p.setLogoPath(rs.getString("LogoPath"));
        p.setStatus(rs.getString("Status"));
        p.setManagerName(rs.getString("ManagerName"));

        return p;
    }
}
