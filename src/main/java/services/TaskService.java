package services;

import dao.TaskDAOImpl;
import dto.TaskDTO;
import interfaces.ITaskDAO;

import java.util.List;

public class TaskService {

    private final ITaskDAO taskDAO = new TaskDAOImpl();

    public int createTask(TaskDTO task, String[] memberIds) {
        // Business Logic: डिफ़ॉल्ट स्टेटस और प्रायोरिटी सेट करना
        if (task.getStatus() == null || task.getStatus().trim().isEmpty()) {
            task.setStatus("Pending");
        }
        if (task.getPriority() == null || task.getPriority().trim().isEmpty()) {
            task.setPriority("Medium");
        }
        return taskDAO.insertTask(task, memberIds);
    }

    public List<TaskDTO> fetchAllTasks() {
        return taskDAO.getAllTasks();
    }

    public List<TaskDTO> fetchTasksByProject(int projectId) {
        if (projectId <= 0) return null;
        return taskDAO.getTasksByProjectId(projectId);
    }

    public boolean changeTaskStatus(int taskId, String status) {
        if (taskId <= 0 || status == null) return false;

        // Business Logic: स्टेटस के हिसाब से अपने आप Percentage तय करना (Kanban Board के लिए)
        int percentage = 0;
        switch (status.toLowerCase()) {
            case "completed":
                percentage = 100;
                break;
            case "inprogress":
                percentage = 50;
                break;
            case "onhold":
                percentage = 25;
                break;
            case "pending":
            default:
                percentage = 0;
                break;
        }
        return taskDAO.updateTaskStatus(taskId, status, percentage);
    }

    public boolean removeTask(int taskId) {
        if (taskId <= 0) return false;
        return taskDAO.deleteTask(taskId);
    }
}

