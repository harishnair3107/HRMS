
package controller;

import java.io.IOException;
import java.util.List;

import com.google.gson.Gson;

import dto.DesignationDTO;
import services.DesignationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/designations")
public class DesignationController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DesignationService designationService =
            new DesignationService();

    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String departmentIdParam =
                    request.getParameter("departmentId");

            if (departmentIdParam == null ||
                    departmentIdParam.trim().isEmpty()) {

                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write(
                    "{\"error\":\"Department ID is required\"}"
                );
                return;
            }

            int departmentId = Integer.parseInt(departmentIdParam);

            List<DesignationDTO> designations =
                    designationService.getDesignationsByDepartment(departmentId);

            response.getWriter().write(gson.toJson(designations));

        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write(
                "{\"error\":\"Invalid department ID\"}"
            );

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write(
                "{\"error\":\"Unable to load designations\"}"
            );
        }
    }
}
