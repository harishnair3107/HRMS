
package controller;

import java.io.IOException;
import java.util.List;

import com.google.gson.Gson;

import dto.DepartmentDTO;
import services.DepartmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/departments")
public class DepartmentController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DepartmentService departmentService =
            new DepartmentService();

    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            List<DepartmentDTO> departments =
                    departmentService.getAllDepartments();

            response.getWriter().write(gson.toJson(departments));

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write(
                "{\"error\":\"Unable to load departments\"}"
            );
        }
    }
}
