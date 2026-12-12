
package controller;

import dto.ProjectDTO;
import dto.TaskDTO;
import dto.UserDTO;

import services.ProjectService;
import services.TaskService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.sql.Timestamp;
import java.util.List;

@WebServlet("/admin/project")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10
)
public class AdminProjectController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ProjectService projectService = new ProjectService();
    private final TaskService taskService = new TaskService();

   
    private boolean isUserLoggedIn(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null
                && session.getAttribute("userId") != null;
    }

   
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/index"
            );
            return;
        }

        try {

            String action = request.getParameter("action");

            if (action == null) {
                action = "list";
            }

            if ("test".equals(action)) {

                response.setContentType("text/plain");

                List<ProjectDTO> list =
                    projectService.fetchAllProjects();

                response.getWriter().println(
                    "Database Connected! Total Projects found: "
                    + list.size()
                );

                for (ProjectDTO p : list) {
                    response.getWriter().println(
                        "Project: " + p.getProjectName()
                        + " | Client: " + p.getClientName()
                    );
                }

                return;
            }

            switch (action) {

                case "delete":

                    int delId = Integer.parseInt(
                        request.getParameter("id")
                    );

                    projectService.removeProject(delId);

                    response.sendRedirect(
                        request.getContextPath()
                        + "/admin/project?action=list"
                    );

                    break;

                case "details":

                    int viewId = Integer.parseInt(
                        request.getParameter("id")
                    );

                    ProjectDTO project =
                        projectService.fetchProjectById(viewId);

                    List<UserDTO> projectMembers =
                        projectService.fetchProjectMembers(viewId);

                    List<TaskDTO> projectTasks =
                        taskService.fetchTasksByProject(viewId);

                    request.setAttribute("project", project);
                    request.setAttribute("projectMembers", projectMembers);
                    request.setAttribute("projectTasks", projectTasks);

                    request.getRequestDispatcher(
                        "/WEB-INF/views/project-details.jsp"
                    ).forward(request, response);

                    break;

                case "grid":

                    request.setAttribute(
                        "projectList",
                        projectService.fetchAllProjects()
                    );

                    request.setAttribute(
                        "userList",
                        projectService.fetchActiveUsers()
                    );

                    request.getRequestDispatcher(
                        "/WEB-INF/views/projects-grid.jsp"
                    ).forward(request, response);

                    break;

                default:

                    System.out.println(
                        "=== Calling fetchAllProjects() ==="
                    );

                    List<ProjectDTO> pList =
                        projectService.fetchAllProjects();

                    System.out.println(
                        "=== Calling fetchActiveUsers() ==="
                    );

                    List<UserDTO> uList =
                        projectService.fetchActiveUsers();

                    request.setAttribute("projectList", pList);
                    request.setAttribute("userList", uList);

                    request.getRequestDispatcher(
                        "/WEB-INF/views/adminProject.jsp"
                    ).forward(request, response);

                    break;
            }

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                "Unable to process project request", e
            );
        }
    }

    // POST: Add and update project
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        try {

            String action = request.getParameter("action");

            ProjectDTO dto = new ProjectDTO();

            dto.setProjectName(
                request.getParameter("projectName")
            );

            dto.setClientName(
                request.getParameter("clientName")
            );

            String desc = request.getParameter("description");

            dto.setDescription(
                desc != null ? desc : ""
            );

            String prio = request.getParameter("priority");

            dto.setPriority(
                prio != null && !prio.isEmpty()
                    ? prio : "Medium"
            );

            String status = request.getParameter("status");

            dto.setStatus(
                status != null && !status.isEmpty()
                    ? status : "Active"
            );

            String priceType = request.getParameter("priceType");

            dto.setPriceType(
                priceType != null && !priceType.trim().isEmpty()
                    ? priceType : "Fixed"
            );

            String managerName = request.getParameter("managerName");

            dto.setManagerName(
                managerName != null && !managerName.trim().isEmpty()
                    ? managerName : "Admin"
            );

            dto.setLogoPath("assets/img/company/company-01.svg");
            dto.setFilePath("");

            String valStr = request.getParameter("projectValue");

            dto.setProjectValue(
                valStr != null && !valStr.isEmpty()
                    ? new BigDecimal(valStr)
                    : BigDecimal.ZERO
            );

            String startStr = request.getParameter("startDate");
            String endStr = request.getParameter("endDate");

            if (startStr != null && !startStr.isEmpty()) {
                dto.setStartDate(
                    Timestamp.valueOf(startStr + " 00:00:00")
                );
            }

            if (endStr != null && !endStr.isEmpty()) {
                dto.setEndDate(
                    Timestamp.valueOf(endStr + " 00:00:00")
                );
            }

            if ("add".equals(action)) {

                String uploadPath =
                    getServletContext().getRealPath("")
                    + File.separator + "uploads";

                File uploadDir = new File(uploadPath);

                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                // Project Logo Upload
                Part logoPart = request.getPart("projectLogo");

                if (logoPart != null && logoPart.getSize() > 0) {

                    String safeLogoName =
                        Paths.get(
                            logoPart.getSubmittedFileName()
                        ).getFileName().toString();

                    String fileName =
                        System.currentTimeMillis()
                        + "_" + safeLogoName;

                    logoPart.write(
                        uploadPath + File.separator + fileName
                    );

                    dto.setLogoPath("uploads/" + fileName);
                }

                // Project Document Upload
                Part docPart = request.getPart("projectFile");

                if (docPart != null && docPart.getSize() > 0) {

                    String safeDocName =
                        Paths.get(
                            docPart.getSubmittedFileName()
                        ).getFileName().toString();

                    String docName =
                        System.currentTimeMillis()
                        + "_" + safeDocName;

                    docPart.write(
                        uploadPath + File.separator + docName
                    );

                    dto.setFilePath("uploads/" + docName);
                }

                // Assign team members
                String[] memberIds =
                    request.getParameterValues("teamMembers");

                projectService.createProject(dto, memberIds);

            } else if ("update".equals(action)) {

                dto.setProjectId(
                    Integer.parseInt(
                        request.getParameter("projectId")
                    )
                );

                projectService.modifyProject(dto);

            } else {

                throw new IllegalArgumentException(
                    "Invalid project action"
                );
            }

            response.sendRedirect(
                request.getContextPath()
                + "/admin/project?action=list"
            );

        } catch (Exception e) {

            e.printStackTrace();

            throw new ServletException(
                "Unable to save project", e
            );
        }
    }
}
