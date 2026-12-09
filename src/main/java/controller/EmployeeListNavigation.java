
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import services.EmployeeService;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/employee-list")
public class EmployeeListNavigation extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private EmployeeService employeeService;

    @Override
    public void init() {
        employeeService = new EmployeeService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int page = 1;

            String pageParam = request.getParameter("page");

            if (pageParam != null) {
                try {
                    page = Math.max(1, Integer.parseInt(pageParam));
                } catch (NumberFormatException e) {
                    page = 1;
                }
            }

            // Fetch total employee count
            int totalEmployees =
                    employeeService.getTotalEmployees();

            // Calculate total pages
            int totalPages =
                    employeeService.getTotalPages(totalEmployees);

            // Prevent invalid page numbers
            if (totalPages > 0 && page > totalPages) {
                page = totalPages;
            }

            // Fetch employees for current page
            request.setAttribute(
                "employees",
                employeeService.getEmployees(page)
            );

            request.setAttribute("currentPage", page);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalEmployees", totalEmployees);

            request.setAttribute(
                "startEntry",
                totalEmployees == 0 ? 0 : (page - 1) * 10 + 1
            );

            request.setAttribute(
                "endEntry",
                Math.min(page * 10, totalEmployees)
            );

            request.getRequestDispatcher(
            	    "/WEB-INF/views/adminemployee-list.jsp"
            	).forward(request, response);
        } catch (SQLException e) {

            throw new ServletException(
                "Unable to load employees", e
            );
        }
    }
}
