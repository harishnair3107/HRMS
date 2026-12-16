package dto;

public class EmployeeGridDTO {
    private final int employeeId;
    private final String employeeName, email, phone, department, designation, joiningDate, status, profilePicture;

    public EmployeeGridDTO(int employeeId, String employeeName, String email, String phone, String department,
                       String designation, String joiningDate, String status, String profilePicture) {
        this.employeeId = employeeId; this.employeeName = employeeName; this.email = email;
        this.phone = phone; this.department = department; this.designation = designation;
        this.joiningDate = joiningDate; this.status = status; this.profilePicture = profilePicture;
    }
    public int getEmployeeId() { return employeeId; }
    public String getEmployeeName() { return employeeName; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getDepartment() { return department; }
    public String getDesignation() { return designation; }
    public String getJoiningDate() { return joiningDate; }
    public String getStatus() { return status; }
    public String getProfilePicture() { return profilePicture; }
}
