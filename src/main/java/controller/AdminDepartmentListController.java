package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dto.AdminAddDepartmentDTO;
import dto.AdminDepartmentListDTO;
import services.DepartmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
/**
 * Servlet implementation class AdminAddDepartmentController
 */
@WebServlet("/admin/addDepartment")
public class AdminDepartmentListController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
	private DepartmentService departmentService;


    public AdminDepartmentListController() {
        super();
        departmentService = new DepartmentService();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String status = request.getParameter("status");

        if (status == null || status.isEmpty()) {
            status = "All";
        }

        try {

            List<AdminDepartmentListDTO> departments =
                    departmentService.getAllDepartmentsList(status);

            request.setAttribute("departments", departments);
            request.setAttribute("selectedStatus", status);

            request.getRequestDispatcher(
                "/WEB-INF/views/adminAddDepartment.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to load departments", e);
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String departmentName = request.getParameter("departmentName");
        String status = request.getParameter("status");

        try {
            AdminAddDepartmentDTO department = new AdminAddDepartmentDTO(
                departmentName,
                status
            );

            
            departmentService.addDepartment(department);
            
            response.sendRedirect(
                request.getContextPath() + "/admin/addDepartment?success=1"
            );

        } catch (IllegalArgumentException e) {

            request.setAttribute("errorMessage", e.getMessage());

            try {
                request.setAttribute(
                    "departments",
                    departmentService.getAllDepartmentsList("All")
                );

                request.getRequestDispatcher(
                    "/WEB-INF/views/adminAddDepartment.jsp"
                ).forward(request, response);

            } catch (SQLException ex) {
                throw new ServletException(
                    "Unable to reload department list", ex
                );
            }

        } catch (SQLException e) {
            throw new ServletException("Unable to add department", e);
        }
    }

}
