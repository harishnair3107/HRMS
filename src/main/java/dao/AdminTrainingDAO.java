package dao;

import dto.*;
import utils.DBConnection;
import java.sql.*;
import java.util.*;

public class AdminTrainingDAO {
    private interface Mapper<T> { T map(ResultSet r) throws SQLException; }

    private <T> List<T> query(String call, Mapper<T> mapper) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall(call);
             ResultSet r = s.executeQuery()) {
            List<T> list = new ArrayList<>();
            while (r.next()) list.add(mapper.map(r));
            return list;
        }
    }

    public List<TrainingTypeDTO> types() throws SQLException {
        return query("{call sp_trainingtype_list()}", r -> new TrainingTypeDTO(r.getInt("TrainingTypeId"),
            r.getString("TrainingTypeName"), r.getString("Description"), r.getString("Status")));
    }

    public List<TrainerDTO> trainers() throws SQLException {
        return query("{call sp_trainer_list()}", r -> new TrainerDTO(r.getInt("TrainerId"),
            r.getString("FirstName"), r.getString("LastName"), r.getString("Role"), r.getString("Email"),
            r.getString("Description"), r.getString("Status"), r.getLong("Phone"), r.getString("ProfilePicture")));
    }

    public List<String> roles() throws SQLException {
        return query("{call sp_role_names()}", r -> r.getString("RoleName"));
    }

    public void execute(String call, Object... args) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall(call)) {
            for (int i = 0; i < args.length; i++) s.setObject(i + 1, args[i]);
            s.execute();
        }
    }
}
