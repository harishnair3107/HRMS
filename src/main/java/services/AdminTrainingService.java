package services;

import dao.AdminTrainingDAO;
import dto.*;
import java.sql.SQLException;
import java.util.List;

public class AdminTrainingService {
    private final AdminTrainingDAO dao = new AdminTrainingDAO();

    public List<TrainingTypeDTO> types() throws SQLException { return dao.types(); }
    public List<TrainerDTO> trainers() throws SQLException { return dao.trainers(); }
    public List<String> roles() throws SQLException { return dao.roles(); }

    public TrainingTypeDTO type(int id) throws SQLException {
        return types().stream().filter(t -> t.getId() == id).findFirst().orElse(null);
    }

    public TrainerDTO trainer(int id) throws SQLException {
        return trainers().stream().filter(t -> t.getId() == id).findFirst().orElse(null);
    }

    public void saveType(TrainingTypeDTO t) throws SQLException {
        dao.execute("{call sp_trainingtype_save(?,?,?,?)}", t.getId(), required(t.getName()),
            required(t.getDescription()), required(t.getStatus()));
    }

    public void saveTrainer(TrainerDTO t) throws SQLException {
        dao.execute("{call sp_trainer_save(?,?,?,?,?,?,?,?,?)}", t.getId(), required(t.getFirstName()),
            required(t.getLastName()), required(t.getRole()), required(t.getEmail()),
            required(t.getDescription()), required(t.getStatus()), t.getPhone(), t.getPicture());
    }

    public void deleteType(int id) throws SQLException { dao.execute("{call sp_trainingtype_delete(?)}", id); }
    public void deleteTrainer(int id) throws SQLException { dao.execute("{call sp_trainer_delete(?)}", id); }

    private String required(String v) {
        if (v == null || v.isBlank()) throw new IllegalArgumentException("Fill in all the fields.");
        return v.trim();
    }
}
