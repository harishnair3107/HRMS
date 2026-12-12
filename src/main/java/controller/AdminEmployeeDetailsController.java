
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import dto.*;
import services.AdminDetailsService;

@WebServlet("/admin/employee-details")
public class AdminEmployeeDetailsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AdminDetailsService adminDetailsService;

    @Override
    public void init() {
        adminDetailsService = new AdminDetailsService();
    }

    // =====================================================
    // GET LOGGED-IN ADMIN USER ID
    // =====================================================

    private Integer getLoggedInUserId(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            return null;
        }

        String role = (String) session.getAttribute("role");

        if (role == null || !role.equalsIgnoreCase("ADMIN")) {
            return null;
        }

        try {
            return Integer.parseInt(
                session.getAttribute("userId").toString()
            );
        } catch (NumberFormatException e) {
            return null;
        }
    }

    // =====================================================
    // GET EMPLOYEE DETAILS
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Integer userId = getLoggedInUserId(request);

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        try {

            AdminDetailsDTO adminDetails =
                    adminDetailsService.getAdminDetails(userId);

            List<AdminBankDTO> bankDetails =
                    adminDetailsService.getBankDetails(userId);

            List<AdminFamilyDTO> familyList =
                    adminDetailsService.getFamilyDetails(userId);

            List<AdminEducationDTO> educationList =
                    adminDetailsService.getEducationDetails(userId);

            List<AdminExperienceDTO> experienceList =
                    adminDetailsService.getExperienceDetails(userId);

            List<AdminProjectDTO> projectList =
                    adminDetailsService.getProjects(userId);

            // Set attributes for JSP

            request.setAttribute("adminDetails", adminDetails);
            request.setAttribute("bankDetails", bankDetails);
            request.setAttribute("familyList", familyList);
            request.setAttribute("educationList", educationList);
            request.setAttribute("experienceList", experienceList);
            request.setAttribute("projectList", projectList);

            // Forward to JSP

            request.getRequestDispatcher(
                "/WEB-INF/views/adminEmployeeDetails.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to load admin profile", e);
        }
    }

    // =====================================================
    // POST - INSERT AND UPDATE OPERATIONS
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        Integer userId = getLoggedInUserId(request);

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        System.out.println("Received action: " + action);

        try {

            // Always initialize updated
            boolean updated = false;

            switch (action == null ? "" : action) {

                // =========================================
                // UPDATE BASIC DETAILS
                // =========================================

                case "updateBasic": {

                    AdminDetailsDTO dto = new AdminDetailsDTO();

                    dto.setUserId(userId);
                    dto.setFirstName(request.getParameter("firstName"));
                    dto.setLastName(request.getParameter("lastName"));
                    dto.setEmail(request.getParameter("email"));
                    dto.setPhoneNumber(request.getParameter("phoneNumber"));

                    updated = adminDetailsService.updateBasicDetails(dto);

                    break;
                }

                // =========================================
                // UPDATE PERSONAL DETAILS
                // =========================================

                case "updatePersonal": {

                    AdminDetailsDTO dto = new AdminDetailsDTO();

                    dto.setUserId(userId);
                    dto.setDateOfBirth(request.getParameter("dateOfBirth"));
                    dto.setGender(request.getParameter("gender"));
                    dto.setAddress(request.getParameter("address"));
                    dto.setAboutEmployee(request.getParameter("aboutEmployee"));

                    updated = adminDetailsService.updatePersonalDetails(dto);

                    break;
                }

                // =========================================
                // ADD BANK DETAILS
                // =========================================

                case "addBank": {

                    AdminBankDTO dto = new AdminBankDTO();

                    dto.setBankName(request.getParameter("bankName"));
                    dto.setAccountNumber(request.getParameter("accountNumber"));
                    dto.setIfscCode(request.getParameter("ifscCode"));
                    dto.setBranchName(request.getParameter("branchName"));
                    dto.setUserId(userId);

                    updated = adminDetailsService.addBankDetails(dto);

                    break;
                }

                // =========================================
                // UPDATE BANK DETAILS
                // =========================================

                case "updateBank": {

                    AdminBankDTO dto = new AdminBankDTO();

                    dto.setUserId(userId);

                    dto.setBankDetailId(Integer.parseInt(
                        request.getParameter("bankDetailId")
                    ));

                    dto.setBankName(request.getParameter("bankName"));
                    dto.setAccountNumber(request.getParameter("accountNumber"));
                    dto.setIfscCode(request.getParameter("ifscCode"));
                    dto.setBranchName(request.getParameter("branchName"));

                    updated = adminDetailsService.updateBankDetails(dto);

                    break;
                }

                // =========================================
                // ADD FAMILY DETAILS
                // =========================================

                case "addFamily": {

                    AdminFamilyDTO dto = new AdminFamilyDTO();

                    dto.setName(request.getParameter("name"));
                    dto.setRelation(request.getParameter("relation"));
                    dto.setDateOfBirth(request.getParameter("dateOfBirth"));
                    dto.setPhone(request.getParameter("phone"));
                    dto.setUserId(userId);

                    updated = adminDetailsService.addFamilyDetails(dto);

                    break;
                }

                // =========================================
                // UPDATE FAMILY DETAILS
                // =========================================

                case "updateFamily": {

                    AdminFamilyDTO dto = new AdminFamilyDTO();

                    dto.setUserId(userId);

                    dto.setFamilyDetailId(Integer.parseInt(
                        request.getParameter("familyDetailId")
                    ));

                    dto.setName(request.getParameter("name"));
                    dto.setRelation(request.getParameter("relation"));
                    dto.setDateOfBirth(request.getParameter("dateOfBirth"));
                    dto.setPhone(request.getParameter("phone"));

                    updated = adminDetailsService.updateFamilyDetails(dto);

                    break;
                }

                // =========================================
                // ADD EDUCATION DETAILS
                // =========================================

                case "addEducation": {

                    AdminEducationDTO dto = new AdminEducationDTO();

                    dto.setUserId(userId);
                    dto.setEducationType(request.getParameter("educationType"));
                    dto.setUniversityName(request.getParameter("universityName"));
                    dto.setStartDate(request.getParameter("startDate"));
                    dto.setEndDate(request.getParameter("endDate"));

                    updated = adminDetailsService.addEducationDetails(dto);

                    break;
                }

                // =========================================
                // ADD EXPERIENCE DETAILS
                // =========================================

                case "addExperience": {

                    AdminExperienceDTO dto = new AdminExperienceDTO();

                    dto.setCompanyName(request.getParameter("companyName"));
                    dto.setDesignationName(request.getParameter("designationName"));
                    dto.setFromDate(request.getParameter("fromDate"));
                    dto.setToDate(request.getParameter("toDate"));
                    dto.setUserId(userId);

                    updated = adminDetailsService.addExperienceDetails(dto);

                    break;
                }

                // =========================================
                // UPDATE EXPERIENCE DETAILS
                // =========================================

                case "updateExperience": {

                    AdminExperienceDTO dto = new AdminExperienceDTO();

                    dto.setUserId(userId);

                    dto.setExperienceId(Integer.parseInt(
                        request.getParameter("experienceId")
                    ));

                    dto.setCompanyName(request.getParameter("companyName"));
                    dto.setDesignationName(request.getParameter("designationName"));
                    dto.setFromDate(request.getParameter("fromDate"));
                    dto.setToDate(request.getParameter("toDate"));

                    updated = adminDetailsService.updateExperienceDetails(dto);

                    break;
                }

                // =========================================
                // INVALID ACTION
                // =========================================

                default:

                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid action"
                    );

                    return;
            }

            // =============================================
            // SUCCESS / ERROR MESSAGE
            // =============================================

            if (updated) {

                request.getSession().setAttribute(
                    "successMessage",
                    "Profile details saved successfully."
                );

            } else {

                request.getSession().setAttribute(
                    "errorMessage",
                    "No record was changed. Check the submitted details."
                );
            }

            // Redirect after operation

            response.sendRedirect(
                request.getContextPath() + "/admin/employee-details"
            );

        } catch (NumberFormatException e) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid record ID"
            );

        } catch (Exception e) {

            throw new ServletException(
                "Unable to save admin profile details",
                e
            );
        }
    }
}
