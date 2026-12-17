package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dto.AdminRoleDTO;
import services.AdminRoleService;

@WebServlet("/admin/addRole")
public class AdminRoleController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AdminRoleService roleService;

    public AdminRoleController() {
        super();
        roleService = new AdminRoleService();
    }

    // GET: Display roles
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            List<AdminRoleDTO> roles = roleService.getAllRoles();

            request.setAttribute("roles", roles);

            request.getRequestDispatcher(
                "/WEB-INF/views/adminAddRole.jsp"
            ).forward(request, response);

        } catch (SQLException e) {

            throw new ServletException("Unable to load roles", e);
        }
    }

    // POST: Add role
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {

            String roleName = request.getParameter("roleName");
            String status = request.getParameter("status");

            HttpSession session = request.getSession(false);

            Object userId = session != null
                    ? session.getAttribute("userId") : null;

            if (userId == null) {

                response.sendRedirect(
                    request.getContextPath() + "/index.jsp"
                );
                return;
            }

            AdminRoleDTO role = new AdminRoleDTO();

            role.setRoleName(roleName);
            role.setStatus(status);
            role.setCreatedBy(String.valueOf(userId));

            roleService.addRole(role);

            response.sendRedirect(
                request.getContextPath() + "/admin/addRole?success=1"
            );

        } catch (IllegalArgumentException e) {

            request.getSession().setAttribute(
                "errorMessage", e.getMessage()
            );

            response.sendRedirect(
                request.getContextPath() + "/admin/addRole"
            );

        } catch (Exception e) {

            e.printStackTrace();

            request.getSession().setAttribute(
                "errorMessage",
                "Unable to add role. Please try again."
            );

            response.sendRedirect(
                request.getContextPath() + "/admin/addRole"
            );
        }
    }
}