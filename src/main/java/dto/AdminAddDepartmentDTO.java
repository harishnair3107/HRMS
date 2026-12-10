package dto;

public class AdminAddDepartmentDTO {
	private String departmentName;
    private String status;

    public AdminAddDepartmentDTO() {
    }

    public AdminAddDepartmentDTO(String departmentName, String status) {
        this.departmentName = departmentName;
        this.status = status;
    }

    public String getDepartmentName() {
        return departmentName;
    }

    public void setDepartmentName(String departmentName) {
        this.departmentName = departmentName;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
