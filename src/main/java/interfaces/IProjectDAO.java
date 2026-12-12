package interfaces;

import dto.ProjectDTO;
import dto.UserDTO;
import java.util.List;

public interface IProjectDAO {
	
	
	
    int insertProject(ProjectDTO project, String[] memberIds);
    
    
    List<ProjectDTO> getAllProjects();
    
    
    ProjectDTO getProjectById(int projectId);
    
    
    List<UserDTO> getProjectMembers(int projectId);
    
    
    boolean updateProject(ProjectDTO project);
    
    boolean deleteProject(int projectId);
    
    List<UserDTO> getAllUsers();
    
}
