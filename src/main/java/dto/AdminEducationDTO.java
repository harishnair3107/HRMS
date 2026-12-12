
package dto;

public class AdminEducationDTO {
    private int educationDetailsId;
    private int userId;
    private String educationType;
    private String universityName;
    private String startDate;
    private String endDate;

    public int getEducationDetailsId() { return educationDetailsId; }
    public void setEducationDetailsId(int educationDetailsId) { this.educationDetailsId = educationDetailsId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getEducationType() { return educationType; }
    public void setEducationType(String educationType) { this.educationType = educationType; }

    public String getUniversityName() { return universityName; }
    public void setUniversityName(String universityName) { this.universityName = universityName; }

    public String getStartDate() { return startDate; }
    public void setStartDate(String startDate) { this.startDate = startDate; }

    public String getEndDate() { return endDate; }
    public void setEndDate(String endDate) { this.endDate = endDate; }
}
