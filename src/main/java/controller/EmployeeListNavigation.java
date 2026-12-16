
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

        // Pagination
        int page = 1;
        String pageParam = request.getParameter("page");

        if (pageParam != null) {
            try {
                page = Math.max(1, Integer.parseInt(pageParam));
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        // Read filters
        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");
        String designation = request.getParameter("designation");
        String status = request.getParameter("status");
        String sort = request.getParameter("sort");

        // Defaults
        if (designation == null) designation = "";
        if (status == null) status = "";
        if (sort == null || sort.isEmpty()) sort = "desc";

        // Build filter DTO
        dto.EmployeeFilterDTO filter = new dto.EmployeeFilterDTO();

        filter.setFromDate(
            fromDate == null || fromDate.isBlank()
                ? null : java.time.LocalDate.parse(fromDate)
        );

        filter.setToDate(
            toDate == null || toDate.isBlank()
                ? null : java.time.LocalDate.parse(toDate)
        );

        if (filter.getFromDate() != null
                && filter.getToDate() != null
                && filter.getFromDate().isAfter(filter.getToDate())) {
            throw new IllegalArgumentException(
                    "From date cannot be after To date.");
        }

        if (!status.isEmpty()
                && !status.equals("Active")
                && !status.equals("Inactive")) {
            throw new IllegalArgumentException("Invalid status filter.");
        }

        if (!sort.equals("last7")
                && !sort.equals("asc")
                && !sort.equals("desc")) {
            throw new IllegalArgumentException("Invalid sorting option.");
        }

        filter.setDesignation(designation);
        filter.setStatus(status);
        filter.setSort(sort);

        // Filtered count and pagination
        int totalEmployees =
                employeeService.getFilteredEmployeeCount(filter);

        int totalPages =
                (int) Math.ceil(totalEmployees / 10.0);

        if (totalPages > 0 && page > totalPages) {
            page = totalPages;
        }

        if (page < 1) page = 1;

        request.setAttribute(
                "employees",
                employeeService.getFilteredEmployees(filter, page)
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

        // Keep filter selections in JSP
        request.setAttribute("fromDate", fromDate);
        request.setAttribute("toDate", toDate);
        request.setAttribute("selectedDesignation", designation);
        request.setAttribute("selectedStatus", status);
        request.setAttribute("selectedSort", sort);

        // Dynamic dropdown and dashboard counts
        request.setAttribute(
                "designations",
                employeeService.getDesignationOptions()
        );

        request.setAttribute(
                "activeEmployees",
                employeeService.getEmployeeCountByStatus("Active")
        );

        request.setAttribute(
                "inactiveEmployees",
                employeeService.getEmployeeCountByStatus("Inactive")
        );

        request.setAttribute(
                "newJoiners",
                employeeService.getNewJoinersCount()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/adminemployee-list.jsp"
        ).forward(request, response);

    } catch (IllegalArgumentException e) {

        response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                e.getMessage()
        );

    } catch (SQLException e) {

        throw new ServletException("Unable to load employees", e);
    }
}

}
