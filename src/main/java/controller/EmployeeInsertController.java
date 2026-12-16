
package controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;
import org.mindrot.jbcrypt.BCrypt;
import dao.*;
import dto.EmployeeInsertDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import services.EmployeeService;
import utils.EmailUtil;

@WebServlet("/add-employee")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 7 * 1024 * 1024
)
public class EmployeeInsertController extends HttpServlet {

    private EmployeeService employeeService;

    @Override
    public void init() {
        employeeService = new EmployeeService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {
            request.setCharacterEncoding("UTF-8");

            String password = request.getParameter("password");
            String confirmPassword =
                    request.getParameter("confirmPassword");

            if (password == null ||
                !password.equals(confirmPassword)) {
                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Passwords do not match."
                );
                return;
            }

            EmployeeInsertDTO employee = new EmployeeInsertDTO();

            employee.setFirstName(request.getParameter("firstName"));
            employee.setLastName(request.getParameter("lastName"));
            employee.setEmail(request.getParameter("email"));
            employee.setPassword(request.getParameter("password"));
            employee.setPhoneNumber(request.getParameter("phoneNumber"));
            employee.setJoiningDate(request.getParameter("joiningDate"));
            employee.setDepartmentId(
                Integer.parseInt(request.getParameter("departmentId"))
            );
            employee.setDesignationId(
                Integer.parseInt(request.getParameter("designationId"))
            );
            employee.setAboutEmployee(
                request.getParameter("aboutEmployee")
            );

            // Profile image upload
            Part imagePart = request.getPart("profileImage");
            String profilePicture = "";

            if (imagePart != null && imagePart.getSize() > 0) {

                if (imagePart.getSize() > 5 * 1024 * 1024) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Image must be smaller than 5 MB."
                    );
                    return;
                }

                String contentType = imagePart.getContentType();

                String extension;

                if ("image/jpeg".equalsIgnoreCase(contentType)) {
                    extension = ".jpg";
                } else if ("image/png".equalsIgnoreCase(contentType)) {
                    extension = ".png";
                } else if ("image/gif".equalsIgnoreCase(contentType)) {
                    extension = ".gif";
                } else if ("image/webp".equalsIgnoreCase(contentType)) {
                    extension = ".webp";
                } else {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Only JPG, PNG, GIF and WEBP images are allowed."
                    );
                    return;
                }

                String fileName = UUID.randomUUID() + extension;

                String uploadDirectory =
                    getServletContext().getRealPath(
                        "/uploads/employees"
                    );

                if (uploadDirectory == null) {
                    throw new ServletException(
                        "Upload directory is not available."
                    );
                }

                Path directory = Paths.get(uploadDirectory);
                Files.createDirectories(directory);

                Path filePath = directory.resolve(fileName);

                try (var inputStream = imagePart.getInputStream()) {
                    Files.copy(inputStream, filePath);
                }

                profilePicture =
                    "uploads/employees/" + fileName;
            }

            employee.setProfilePicture(profilePicture);

            int employeeId =
                employeeService.insertEmployee(employee);

            if (employeeId > 0) {

                // Email the login details to the address the admin entered
                int port = request.getServerPort();
                String loginUrl = request.getScheme() + "://"
                        + request.getServerName()
                        + (port == 80 || port == 443 ? "" : ":" + port)
                        + request.getContextPath() + "/index.jsp";

                EmailUtil.sendWelcomeEmailAsync(
                    employee.getEmail(),
                    employee.getFirstName(),
                    password,
                    loginUrl
                );

                response.sendRedirect(
                    request.getContextPath() + "/admin/employee-list"
                );
            } else {
                response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Employee could not be added."
                );
            }

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid department or designation."
            );

        } catch (IllegalArgumentException e) {

            request.getSession().setAttribute(
                "errorMessage",
                e.getMessage()
            );

            response.sendRedirect(
                request.getContextPath() + "/admin/employee-list"
            );
        }

         catch (Exception e) {

            log("Error while inserting employee", e);

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Something went wrong while adding employee."
            );
        }
    }
}
