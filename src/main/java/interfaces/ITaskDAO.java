package interfaces;

import java.util.List;

import dto.TaskDTO;

public interface ITaskDAO {
	
    int insertTask(TaskDTO task, String[] memberIds);
    
    List<TaskDTO> getAllTasks();
    
    List<TaskDTO> getTasksByProjectId(int projectId);
    
    boolean updateTaskStatus(int taskId, String status, int percentage);
    
    boolean deleteTask(int taskId);
}
