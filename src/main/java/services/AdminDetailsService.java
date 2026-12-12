package services;

import java.sql.SQLException;
import java.util.List;

import dao.AdminDetailsDAO;
import dto.*;

public class AdminDetailsService {

    private final AdminDetailsDAO adminDetailsDAO;

    public AdminDetailsService() {
        this.adminDetailsDAO = new AdminDetailsDAO();
    }

    public AdminDetailsDTO getAdminDetails(int userId)
            throws SQLException {
        return adminDetailsDAO.getAdminDetails(userId);
    }

    public boolean updateBasicDetails(AdminDetailsDTO dto)
            throws SQLException {
        return adminDetailsDAO.updateBasicDetails(dto);
    }

    public boolean updatePersonalDetails(AdminDetailsDTO dto)
            throws SQLException {
        return adminDetailsDAO.updatePersonalDetails(dto);
    }

    // BANK

    public List<AdminBankDTO> getBankDetails(int userId)
            throws SQLException {
        return adminDetailsDAO.getBankDetails(userId);
    }

    public boolean addBankDetails(AdminBankDTO dto)
            throws SQLException {
        return adminDetailsDAO.addBankDetails(dto);
    }

    public boolean updateBankDetails(AdminBankDTO dto)
            throws SQLException {
        return adminDetailsDAO.updateBankDetails(dto);
    }

    // FAMILY

    public List<AdminFamilyDTO> getFamilyDetails(int userId)
            throws SQLException {
        return adminDetailsDAO.getFamilyDetails(userId);
    }

    public boolean addFamilyDetails(AdminFamilyDTO dto)
            throws SQLException {
        return adminDetailsDAO.addFamilyDetails(dto);
    }

    public boolean updateFamilyDetails(AdminFamilyDTO dto)
            throws SQLException {
        return adminDetailsDAO.updateFamilyDetails(dto);
    }

    // EDUCATION

    public List<AdminEducationDTO> getEducationDetails(int userId)
            throws SQLException {
        return adminDetailsDAO.getEducationDetails(userId);
    }

    public boolean addEducationDetails(AdminEducationDTO dto)
            throws SQLException {
        return adminDetailsDAO.addEducationDetails(dto);
    }

    // EXPERIENCE

    public List<AdminExperienceDTO> getExperienceDetails(int userId)
            throws SQLException {
        return adminDetailsDAO.getExperienceDetails(userId);
    }

    public boolean addExperienceDetails(AdminExperienceDTO dto)
            throws SQLException {
        return adminDetailsDAO.addExperienceDetails(dto);
    }

    public boolean updateExperienceDetails(AdminExperienceDTO dto)
            throws SQLException {
        return adminDetailsDAO.updateExperienceDetails(dto);
    }

    // PROJECTS

    public List<AdminProjectDTO> getProjects(int userId)
            throws SQLException {
        return adminDetailsDAO.getProjects(userId);
    }
}