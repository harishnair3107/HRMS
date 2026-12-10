package dto;

public class AdminDepartmentListDTO {

    private int departmentId;
    private String name;
    private int employeeCount;
    private String status;

    public AdminDepartmentListDTO() {
    }

    public AdminDepartmentListDTO(int departmentId, String name,
                         int employeeCount, String status) {
        this.departmentId = departmentId;
        this.name = name;
        this.employeeCount = employeeCount;
        this.status = status;
    }

    public int getDepartmentId() {
        return departmentId;
    }

    public void setDepartmentId(int departmentId) {
        this.departmentId = departmentId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getEmployeeCount() {
        return employeeCount;
    }

    public void setEmployeeCount(int employeeCount) {
        this.employeeCount = employeeCount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}