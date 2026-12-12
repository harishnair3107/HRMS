
package controller;

import services.ProjectService;
import services.AdminReportService;
import services.TaskService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/report")
public class AdminReportController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AdminReportService reportService = new AdminReportService();
    private final ProjectService projectService = new ProjectService();
    private final TaskService taskService = new TaskService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Session Validation
    	HttpSession session = request.getSession(false);

    	// 1. Authentication check
    	if (session == null || session.getAttribute("userId") == null) {
    	    response.sendRedirect(request.getContextPath() + "/login");
    	    return;
    	}

    	// 2. Authorization check
    	String role = (String) session.getAttribute("role");

    	if (role == null || !"Admin".equalsIgnoreCase(role)) {
    	    response.sendRedirect(request.getContextPath() + "/unauthorized");
    	    return;
    	}
        String type = request.getParameter("type");

        if (type == null) {
            type = "project";
        }

        switch (type.toLowerCase()) {

            case "employee":
                request.setAttribute("stats", reportService.fetchEmployeeStats());
                request.setAttribute("reportList", reportService.fetchEmployeeReport());
                request.getRequestDispatcher("/WEB-INF/views/adminEmployee-report.jsp")
                       .forward(request, response);
                break;

            case "attendance":
                request.setAttribute("stats", reportService.fetchAttendanceStats());
                request.setAttribute("reportList", reportService.fetchAttendanceReport());
                request.getRequestDispatcher("/WEB-INF/views/adminAttendance-report.jsp")
                       .forward(request, response);
                break;

            case "leave":
                request.setAttribute("stats", reportService.fetchLeaveStats());
                request.setAttribute("reportList", reportService.fetchLeaveReport());
                request.getRequestDispatcher("/WEB-INF/views/adminLeave-report.jsp")
                       .forward(request, response);
                break;

            case "payslip":
                request.setAttribute("stats", reportService.fetchPayslipStats());
                request.setAttribute("reportList", reportService.fetchPayslipReport());
                request.getRequestDispatcher("/WEB-INF/views/adminPayslip-report.jsp")
                       .forward(request, response);
                break;

            case "daily":
                request.setAttribute("stats", reportService.fetchAttendanceStats());
                request.setAttribute("reportList", reportService.fetchDailyReport());
                request.getRequestDispatcher("/WEB-INF/views/adminDaily-report.jsp")
                       .forward(request, response);
                break;

            case "task":
                request.setAttribute("stats", reportService.fetchTaskStats());
                request.setAttribute("taskList", taskService.fetchAllTasks());
                request.setAttribute("projectList", projectService.fetchAllProjects());
                request.getRequestDispatcher("/WEB-INF/views/adminTask-report.jsp")
                       .forward(request, response);
                break;

            case "project":
            default:
                request.setAttribute("stats", reportService.fetchProjectStats());
                request.setAttribute("projectList", projectService.fetchAllProjects());
                request.getRequestDispatcher("/WEB-INF/views/adminProject-report.jsp")
                       .forward(request, response);
                break;
        }
    }
}
