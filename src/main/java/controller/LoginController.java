package controller;

import java.io.IOException;
import java.sql.SQLException;

import dto.AuthUserDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import services.AuthService;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AuthService authService;

    @Override
    public void init() {
        authService = new AuthService();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            AuthUserDTO user = authService.login(email, password);

            if (user == null) {
                request.setAttribute(
                    "errorMessage",
                    "Invalid email or password."
                );

                request.getRequestDispatcher("/index.jsp")
                       .forward(request, response);
                return;
            }

            // Create or renew the session after successful authentication
            HttpSession oldSession = request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);

            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName",
                user.getFirstName() + " " + user.getLastName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("roleId", user.getRoleId());

            // Redirect according to role
            switch (user.getRoleId()) {

                case 3:
                    session.setAttribute("role", "ADMIN");
                    response.sendRedirect(
                        request.getContextPath() + "/admin/dashboard"
                    );
                    break;

                case 8:
                    session.setAttribute("role", "MANAGER");
                    response.sendRedirect(
                        request.getContextPath() + "/manager/dashboard"
                    );
                    break;

                case 10:
                    session.setAttribute("role", "EMPLOYEE");
                    response.sendRedirect(
                        request.getContextPath() + "/employee/dashboard"
                    );
                    break;

                default:
                    session.invalidate();
                    request.setAttribute(
                        "errorMessage",
                        "Your account has an invalid role."
                    );
                    request.getRequestDispatcher("/index.jsp")
                           .forward(request, response);
            }

        } catch (IllegalArgumentException e) {

            request.setAttribute("errorMessage", e.getMessage());
            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            throw new ServletException("Login failed.", e);
        }
    }
}