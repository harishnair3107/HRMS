package dto;

public class DashboardEmployeeDTO {
    private final String fullName;
    private final String profilePicture;
    private final String departmentName;

    public DashboardEmployeeDTO(String fullName, String profilePicture, String departmentName) {
        this.fullName = fullName;
        this.profilePicture = profilePicture;
        this.departmentName = departmentName;
    }
    public String getFullName() { return fullName; }
    public String getProfilePicture() { return profilePicture; }
    public String getDepartmentName() { return departmentName; }
}
