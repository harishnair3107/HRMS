package controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import services.DepartmentService;

@WebServlet("/admin/deactivateDepartment")
public class DeactivateDepartmentController extends HttpServlet {

    private final DepartmentService departmentService =
            new DepartmentService();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int departmentId = Integer.parseInt(
                    request.getParameter("departmentId"));
            	System.out.println(departmentId);
            departmentService.deactivateDepartment(departmentId);

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/addDepartment?status="
                    + request.getParameter("status"));

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid department ID");
        } catch (SQLException e) {
            throw new ServletException("Unable to deactivate department", e);
        }
    }
}