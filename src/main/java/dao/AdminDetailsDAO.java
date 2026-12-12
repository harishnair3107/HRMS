
package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import dto.*;
import utils.DBConnection;

public class AdminDetailsDAO {

    // Convert HTML date/datetime input into SQL Timestamp
    private Timestamp toTimestamp(String value) throws SQLException {

        if (value == null || value.trim().isEmpty()) {
            return null;
        }

        try {
            if (value.length() == 10) {
                value += " 00:00:00";
            }

            return Timestamp.valueOf(value.replace("T", " "));

        } catch (IllegalArgumentException e) {
            throw new SQLException("Invalid date: " + value, e);
        }
    }

    // =====================================================
    // ADMIN / EMPLOYEE BASIC DETAILS
    // =====================================================

    public AdminDetailsDTO getAdminDetails(int userId) throws SQLException {

        String sql = "{CALL sp_admin_get_details(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                if (rs.next()) {

                    AdminDetailsDTO dto = new AdminDetailsDTO();

                    dto.setUserId(rs.getInt("UserId"));
                    dto.setFirstName(rs.getString("FirstName"));
                    dto.setLastName(rs.getString("LastName"));
                    dto.setEmail(rs.getString("Email"));
                    dto.setPhoneNumber(rs.getString("PhoneNumber"));
                    dto.setDateOfJoining(rs.getString("DateOfJoining"));
                    dto.setDateOfBirth(rs.getString("DateOfBirth"));
                    dto.setGender(rs.getString("Gender"));
                    dto.setAddress(rs.getString("Address"));
                    dto.setAboutEmployee(rs.getString("AboutEmployee"));
                    dto.setProfilePicture(rs.getString("ProfilePicture"));
                    dto.setReportingManager(rs.getString("ReportingManager"));
                    dto.setStatus(rs.getString("Status"));
                    dto.setDepartmentName(rs.getString("DepartmentName"));
                    dto.setDesignationName(rs.getString("DesignationName"));
                    dto.setRoleName(rs.getString("RoleName"));

                    return dto;
                }
            }
        }

        return null;
    }

    public boolean updateBasicDetails(AdminDetailsDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_update_basic(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, dto.getUserId());
            cs.setString(2, dto.getFirstName());
            cs.setString(3, dto.getLastName());
            cs.setString(4, dto.getEmail());
            cs.setString(5, dto.getPhoneNumber());

            return cs.executeUpdate() > 0;
        }
    }

    public boolean updatePersonalDetails(AdminDetailsDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_update_personal(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, dto.getUserId());
            cs.setTimestamp(2, toTimestamp(dto.getDateOfBirth()));
            cs.setString(3, dto.getGender());
            cs.setString(4, dto.getAddress());
            cs.setString(5, dto.getAboutEmployee());

            return cs.executeUpdate() > 0;
        }
    }

    // =====================================================
    // BANK DETAILS
    // =====================================================

    public List<AdminBankDTO> getBankDetails(int userId) throws SQLException {

        List<AdminBankDTO> list = new ArrayList<>();
        String sql = "{CALL sp_admin_get_bank(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminBankDTO dto = new AdminBankDTO();

                    dto.setBankDetailId(rs.getInt("BankDetailId"));
                    dto.setUserId(rs.getInt("UserId"));
                    dto.setBankName(rs.getString("BankName"));
                    dto.setAccountNumber(rs.getString("AccountNumber"));
                    dto.setIfscCode(rs.getString("IFSCCode"));
                    dto.setBranchName(rs.getString("BranchName"));

                    list.add(dto);
                }
            }
        }

        return list;
    }

    // ADD NEW BANK DETAILS
    public boolean addBankDetails(AdminBankDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_add_bank(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, dto.getBankName());
            cs.setString(2, dto.getAccountNumber());
            cs.setString(3, dto.getIfscCode());
            cs.setString(4, dto.getBranchName());
            cs.setInt(5, dto.getUserId());

            return cs.executeUpdate() > 0;
        }
    }

    // UPDATE EXISTING BANK DETAILS
    public boolean updateBankDetails(AdminBankDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_update_bank(?,?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, dto.getBankDetailId());
            cs.setInt(2, dto.getUserId());
            cs.setString(3, dto.getBankName());
            cs.setString(4, dto.getAccountNumber());
            cs.setString(5, dto.getIfscCode());
            cs.setString(6, dto.getBranchName());

            return cs.executeUpdate() > 0;
        }
    }

    // =====================================================
    // FAMILY DETAILS
    // =====================================================

    public List<AdminFamilyDTO> getFamilyDetails(int userId) throws SQLException {

        List<AdminFamilyDTO> list = new ArrayList<>();
        String sql = "{CALL sp_admin_get_family(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminFamilyDTO dto = new AdminFamilyDTO();

                    dto.setFamilyDetailId(rs.getInt("FamilyDetailId"));
                    dto.setUserId(rs.getInt("UserId"));
                    dto.setName(rs.getString("Name"));
                    dto.setRelation(rs.getString("Relation"));
                    dto.setDateOfBirth(rs.getString("DateOfBirth"));
                    dto.setPhone(rs.getString("phone"));

                    list.add(dto);
                }
            }
        }

        return list;
    }

    // ADD NEW FAMILY MEMBER
    public boolean addFamilyDetails(AdminFamilyDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_add_family(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, dto.getName());
            cs.setString(2, dto.getRelation());
            cs.setTimestamp(3, toTimestamp(dto.getDateOfBirth()));
            cs.setString(4, dto.getPhone());
            cs.setInt(5, dto.getUserId());

            return cs.executeUpdate() > 0;
        }
    }

    // UPDATE EXISTING FAMILY MEMBER
    public boolean updateFamilyDetails(AdminFamilyDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_update_family(?,?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, dto.getFamilyDetailId());
            cs.setInt(2, dto.getUserId());
            cs.setString(3, dto.getName());
            cs.setString(4, dto.getRelation());
            cs.setTimestamp(5, toTimestamp(dto.getDateOfBirth()));
            cs.setString(6, dto.getPhone());

            return cs.executeUpdate() > 0;
        }
    }

    // =====================================================
    // EDUCATION DETAILS
    // =====================================================

    public List<AdminEducationDTO> getEducationDetails(int userId) throws SQLException {

        List<AdminEducationDTO> list = new ArrayList<>();
        String sql = "{CALL sp_admin_get_education(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminEducationDTO dto = new AdminEducationDTO();

                    dto.setEducationDetailsId(rs.getInt("EducationDetailsId"));
                    dto.setUserId(rs.getInt("UserId"));
                    dto.setEducationType(rs.getString("EducationType"));
                    dto.setUniversityName(rs.getString("UniversityName"));
                    dto.setStartDate(rs.getString("startdate"));
                    dto.setEndDate(rs.getString("enddate"));

                    list.add(dto);
                }
            }
        }

        return list;
    }

    // ADD EDUCATION DETAILS
    public boolean addEducationDetails(AdminEducationDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_add_education(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, dto.getEducationType());
            cs.setString(2, dto.getUniversityName());
            cs.setInt(3, dto.getUserId());
            cs.setTimestamp(4, toTimestamp(dto.getStartDate()));
            cs.setTimestamp(5, toTimestamp(dto.getEndDate()));

            return cs.executeUpdate() >= 0;
        }
    }

    // =====================================================
    // EXPERIENCE DETAILS
    // =====================================================

    public List<AdminExperienceDTO> getExperienceDetails(int userId) throws SQLException {

        List<AdminExperienceDTO> list = new ArrayList<>();
        String sql = "{CALL sp_admin_get_experience(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminExperienceDTO dto = new AdminExperienceDTO();

                    dto.setExperienceId(rs.getInt("ExperienceId"));
                    dto.setUserId(rs.getInt("UserId"));
                    dto.setCompanyName(rs.getString("CompanyName"));
                    dto.setDesignationName(rs.getString("DesignationName"));
                    dto.setFromDate(rs.getString("FromDate"));
                    dto.setToDate(rs.getString("ToDate"));

                    list.add(dto);
                }
            }
        }

        return list;
    }

    // ADD NEW EXPERIENCE
    public boolean addExperienceDetails(AdminExperienceDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_add_experience(?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setString(1, dto.getCompanyName());
            cs.setString(2, dto.getDesignationName());
            cs.setTimestamp(3, toTimestamp(dto.getFromDate()));
            cs.setTimestamp(4, toTimestamp(dto.getToDate()));
            cs.setInt(5, dto.getUserId());

            return cs.executeUpdate() > 0;
        }
    }

    // UPDATE EXISTING EXPERIENCE
    public boolean updateExperienceDetails(AdminExperienceDTO dto) throws SQLException {

        String sql = "{CALL sp_admin_update_experience(?,?,?,?,?,?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, dto.getExperienceId());
            cs.setInt(2, dto.getUserId());
            cs.setString(3, dto.getCompanyName());
            cs.setString(4, dto.getDesignationName());
            cs.setTimestamp(5, toTimestamp(dto.getFromDate()));
            cs.setTimestamp(6, toTimestamp(dto.getToDate()));

            return cs.executeUpdate() > 0;
        }
    }

    // =====================================================
    // PROJECT DETAILS
    // =====================================================

    public List<AdminProjectDTO> getProjects(int userId) throws SQLException {

        List<AdminProjectDTO> projects = new ArrayList<>();
        String sql = "{CALL sp_admin_get_projects(?)}";

        try (Connection con = DBConnection.getConnection();
             CallableStatement cs = con.prepareCall(sql)) {

            cs.setInt(1, userId);

            try (ResultSet rs = cs.executeQuery()) {

                while (rs.next()) {

                    AdminProjectDTO project = new AdminProjectDTO();

                    project.setProjectId(rs.getInt("ProjectId"));
                    project.setProjectName(rs.getString("ProjectName"));
                    project.setClientName(rs.getString("ClientName"));
                    project.setDescription(rs.getString("Description"));

                    project.setStartDate(rs.getTimestamp("StartDate"));
                    project.setEndDate(rs.getTimestamp("EndDate"));

                    project.setPriority(rs.getString("Priority"));
                    project.setProjectValue(rs.getDouble("ProjectValue"));
                    project.setPriceType(rs.getString("PriceType"));

                    project.setFilePath(rs.getString("FilePath"));
                    project.setLogoPath(rs.getString("LogoPath"));

                    project.setStatus(rs.getString("Status"));
                    project.setManagerName(rs.getString("ManagerName"));

                    projects.add(project);
                }
            }
        }

        return projects;
    }
}
