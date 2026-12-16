
package controller;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import services.DepartmentService;

@WebServlet("/admin/updateDepartment")
public class UpdateDepartmentController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DepartmentService departmentService;

    @Override
    public void init() throws ServletException {
        departmentService = new DepartmentService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int departmentId = Integer.parseInt(
                    request.getParameter("departmentId"));

            String departmentName =
                    request.getParameter("departmentName");

            String status =
                    request.getParameter("status");

            departmentService.updateDepartment(
                    departmentId,
                    departmentName,
                    status
            );

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/addDepartment?status="
                    + status
                    + "&updated=1"
            );

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid department ID"
            );

        } catch (IllegalArgumentException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    e.getMessage()
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to update department", e
            );
        }
    }
}
