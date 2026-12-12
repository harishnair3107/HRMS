package services;

import dao.ProjectDAOImpl;
import dto.ProjectDTO;
import dto.UserDTO;
import interfaces.IProjectDAO;
import java.math.BigDecimal;
import java.util.List;

public class ProjectService {

    private final IProjectDAO projectDAO = new ProjectDAOImpl();

    public int createProject(ProjectDTO project, String[] memberIds) {
        
        if (project.getProjectValue() == null) {
            project.setProjectValue(BigDecimal.ZERO);
        }
        if (project.getStatus() == null || project.getStatus().trim().isEmpty()) {
            project.setStatus("Active");
        }
        if (project.getLogoPath() == null || project.getLogoPath().trim().isEmpty()) {
            project.setLogoPath("assets/img/profiles/avatar-01.jpg");
        }
        return projectDAO.insertProject(project, memberIds);
    }

    public List<ProjectDTO> fetchAllProjects() {
        return projectDAO.getAllProjects();
    }

    public ProjectDTO fetchProjectById(int projectId) {
        if (projectId <= 0) return null;
        return projectDAO.getProjectById(projectId);
    }

    public List<UserDTO> fetchProjectMembers(int projectId) {
        return projectDAO.getProjectMembers(projectId);
    }

    public boolean modifyProject(ProjectDTO project) {
        if (project.getProjectId() <= 0) return false;
        return projectDAO.updateProject(project);
    }

    public boolean removeProject(int projectId) {
        if (projectId <= 0) return false;
        return projectDAO.deleteProject(projectId);
    }

    public List<UserDTO> fetchActiveUsers() {
        return projectDAO.getAllUsers();
    }
}

