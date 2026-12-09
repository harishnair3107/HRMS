
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import services.EmployeeService;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/employee-status")
public class EmployeeStatusController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeService employeeService;

    @Override
    public void init() {
        employeeService = new EmployeeService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String employeeIdParam = request.getParameter("employeeId");
        String pageParam = request.getParameter("page");

        int page = 1;

        try {
            if (pageParam != null) {
                page = Math.max(1, Integer.parseInt(pageParam));
            }

            int employeeId = Integer.parseInt(employeeIdParam);

            boolean updated =
                    employeeService.toggleEmployeeStatus(employeeId);

            if (!updated) {
                response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Employee not found"
                );
                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/admin/employee-list?page=" + page
            );

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid employee ID or page"
            );

        } catch (SQLException e) {

            throw new ServletException(
                "Unable to update employee status", e
            );
        }
    }
}
