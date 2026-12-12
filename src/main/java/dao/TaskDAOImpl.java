package dao;

import dto.TaskDTO;
import interfaces.ITaskDAO;
import utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskDAOImpl implements ITaskDAO {

    @Override
    public int insertTask(TaskDTO t, String[] memberIds) {
        int newTaskId = 0;
        String sql = "{CALL sp_InsertTask(?, ?, ?, ?, ?, ?, ?, ?)}";
        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {

            cs.setInt(1, t.getProjectId());
            cs.setString(2, t.getTitle());
            cs.setString(3, t.getDescription());
            cs.setString(4, t.getStatus());
            cs.setString(5, t.getPriority());
            cs.setString(6, t.getFilePath());
            cs.setTimestamp(7, t.getDeadline());
            cs.registerOutParameter(8, Types.INTEGER);

            cs.executeUpdate();
            newTaskId = cs.getInt(8);

            if (newTaskId > 0 && memberIds != null) {
                try (CallableStatement csMember = conn.prepareCall("{CALL sp_AssignTaskMember(?, ?)}")) {
                    for (String uid : memberIds) {
                        csMember.setInt(1, newTaskId);
                        csMember.setInt(2, Integer.parseInt(uid));
                        csMember.addBatch();
                    }
                    csMember.executeBatch();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return newTaskId;
    }

    @Override
    public List<TaskDTO> getAllTasks() {
        List<TaskDTO> list = new ArrayList<>();
        String sql = "{CALL sp_GetAllTasks()}";
        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql);
             ResultSet rs = cs.executeQuery()) {
            while (rs.next()) {
                TaskDTO t = new TaskDTO();
                t.setTaskId(rs.getInt("TaskId"));
                t.setProjectId(rs.getInt("ProjectId"));
                t.setProjectName(rs.getString("ProjectName"));
                t.setTitle(rs.getString("Title"));
                t.setDescription(rs.getString("Description"));
                t.setStatus(rs.getString("Status"));
                t.setPriority(rs.getString("Priority"));
                t.setFilePath(rs.getString("FilePath"));
                t.setDeadline(rs.getTimestamp("Deadline"));
                t.setPercentage(rs.getInt("Percentage"));
                list.add(t);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public List<TaskDTO> getTasksByProjectId(int projectId) {
        List<TaskDTO> list = new ArrayList<>();
        String sql = "{CALL sp_GetTasksByProjectId(?)}";
        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            cs.setInt(1, projectId);
            try (ResultSet rs = cs.executeQuery()) {
                while (rs.next()) {
                    TaskDTO t = new TaskDTO();
                    t.setTaskId(rs.getInt("TaskId"));
                    t.setProjectId(rs.getInt("ProjectId"));
                    t.setTitle(rs.getString("Title"));
                    t.setDescription(rs.getString("Description"));
                    t.setStatus(rs.getString("Status"));
                    t.setPriority(rs.getString("Priority"));
                    t.setFilePath(rs.getString("FilePath"));
                    t.setDeadline(rs.getTimestamp("Deadline"));
                    t.setPercentage(rs.getInt("Percentage"));
                    list.add(t);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean updateTaskStatus(int taskId, String status, int percentage) {
        String sql = "{CALL sp_UpdateTaskStatus(?, ?, ?)}";
        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            cs.setInt(1, taskId);
            cs.setString(2, status);
            cs.setInt(3, percentage);
            return cs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteTask(int taskId) {
        String sql = "{CALL sp_DeleteTask(?)}";
        try (Connection conn = DBConnection.getConnection();
             CallableStatement cs = conn.prepareCall(sql)) {
            cs.setInt(1, taskId);
            return cs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
