package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import services.DepartmentService;
import services.DesignationService;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dto.AdminAddDesignationDTO;
import dto.AdminDesignationListDTO;
import dto.DepartmentDTO;


/**
 * Servlet implementation class AdminDesignationListController
 */
@WebServlet("/admin/addDesignation")
public class AdminDesignationListController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	private DesignationService designationService;
	private DepartmentService departmentService;
    public AdminDesignationListController() {
        super();
        // TODO Auto-generated constructor stub
         designationService =new DesignationService();
         departmentService = new DepartmentService();
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            List<AdminDesignationListDTO> designations =
                    designationService.getAllDesignationsForAdmin();

            List<DepartmentDTO> departments =
                    departmentService.getAllDepartments();

            request.setAttribute("designations", designations);
            request.setAttribute("departments", departments);

            request.getRequestDispatcher(
                "/WEB-INF/views/adminAddDesignations.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to load designations", e);
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            int departmentId = Integer.parseInt(
                    request.getParameter("departmentId"));

            String name = request.getParameter("name");
            String status = request.getParameter("status");

            HttpSession session = request.getSession(false);

            // Use the session attribute your login controller actually sets.
            Object userId = session != null
                    ? session.getAttribute("userId") : null;

            if (userId == null) {
                response.sendRedirect(
                    request.getContextPath() + "/index");
                return;
            }

            AdminAddDesignationDTO designation =
                    new AdminAddDesignationDTO();

            designation.setDepartmentId(departmentId);
            designation.setName(name);
            designation.setStatus(status);
            designation.setCreatedBy(String.valueOf(userId));

            designationService.addDesignation(designation);

            response.sendRedirect(
                request.getContextPath()
                + "/admin/addDesignation?success=1");

        } catch (NumberFormatException e) {

            request.setAttribute("errorMessage",
                    "Please select a valid department.");

            request.getRequestDispatcher(
                    "/WEB-INF/views/adminAddDesignations.jsp")
                    .forward(request, response);

        } catch (IllegalArgumentException e) {

            request.setAttribute("errorMessage", e.getMessage());

            request.getRequestDispatcher(
                    "/WEB-INF/views/adminAddDesignations.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("errorMessage",
                    "Unable to add designation. Please try again.");

            request.getRequestDispatcher(
                    "/WEB-INF/views/adminAddDesignations.jsp")
                    .forward(request, response);
        }
    }
}
