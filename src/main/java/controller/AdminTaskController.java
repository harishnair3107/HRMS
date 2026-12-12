package controller;

import dto.TaskDTO;
import services.ProjectService;
import services.TaskService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Timestamp;

@WebServlet("/admin/task")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10)
public class AdminTaskController extends HttpServlet {
	private static final long serialVersionUID = 1L;
    private final TaskService taskService = new TaskService();
    private final ProjectService projectService = new ProjectService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "delete":
                int delId = Integer.parseInt(request.getParameter("id"));
                taskService.removeTask(delId);
                response.sendRedirect("admin/task?action=list");
                break;

            case "updateStatus":
                int taskId = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");
                taskService.changeTaskStatus(taskId, status);
                
                String redirectPage = request.getParameter("from");
                if ("board".equals(redirectPage)) {
                    response.sendRedirect("task?action=board");
                } else {
                    response.sendRedirect("admin/task?action=list");
                }
                break;

            case "board":
                request.setAttribute("taskList", taskService.fetchAllTasks());
                request.setAttribute("projectList", projectService.fetchAllProjects());
                request.setAttribute("userList", projectService.fetchActiveUsers());
                request.getRequestDispatcher("/WEB-INF/views/adminTaskBoard.jsp").forward(request, response);
                break;

            default: // list
                request.setAttribute("taskList", taskService.fetchAllTasks());
                request.setAttribute("projectList", projectService.fetchAllProjects());
                request.setAttribute("userList", projectService.fetchActiveUsers());
                request.getRequestDispatcher("/WEB-INF/views/adminTask.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println("AdminTaskController doPost called");
        System.out.println("Request URI: " + request.getRequestURI());
        System.out.println("Action: " + request.getParameter("action"));

        if ("add".equals(action)) {
            TaskDTO dto = new TaskDTO();
            dto.setProjectId(Integer.parseInt(request.getParameter("projectId")));
            dto.setTitle(request.getParameter("title"));
            dto.setDescription(request.getParameter("description"));
            dto.setStatus(request.getParameter("status"));
            dto.setPriority(request.getParameter("priority"));

            String deadlineStr = request.getParameter("deadline");
            if (deadlineStr != null && !deadlineStr.isEmpty()) {
                dto.setDeadline(Timestamp.valueOf(deadlineStr + " 00:00:00"));
            }

            // Task Attachment Upload
            String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            Part docPart = request.getPart("attachment");
            if (docPart != null && docPart.getSize() > 0) {
                String safeDocName = Paths.get(docPart.getSubmittedFileName()).getFileName().toString();
                String docName = System.currentTimeMillis() + "_" + safeDocName;
                docPart.write(uploadPath + File.separator + docName);
                dto.setFilePath("uploads/" + docName);
            }

            String[] memberIds = request.getParameterValues("taskMembers");
            taskService.createTask(dto, memberIds);

            // अगर Task Board से add किया गया है तो वापस board पर भेजें
            if ("board".equals(request.getParameter("redirectPage"))) {
                response.sendRedirect("admin/task?action=board");
                return;
            }
        } else if ("assignBoard".equals(action)) {
            int taskId = Integer.parseInt(request.getParameter("taskId"));
            int percentage = Integer.parseInt(request.getParameter("percentage"));
            String autoStatus = (percentage >= 100) ? "Completed" : (percentage >= 50 ? "Inprogress" : (percentage > 0 ? "Onhold" : "Pending"));
            taskService.changeTaskStatus(taskId, autoStatus);
            response.sendRedirect("admin/task?action=board");
            return;
        }

        response.sendRedirect("admin/task?action=list");
    }
}
