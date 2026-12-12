package dto;

public class AdminDesignationListDTO {

    private int designationId;
    private String designationName;
    private String departmentName;
    private int employeeCount;
    private String status;

    public AdminDesignationListDTO() {
    }

    public AdminDesignationListDTO(int designationId, String designationName,
            String departmentName, int employeeCount, String status) {

        this.designationId = designationId;
        this.designationName = designationName;
        this.departmentName = departmentName;
        this.employeeCount = employeeCount;
        this.status = status;
    }

    public int getDesignationId() {
        return designationId;
    }

    public void setDesignationId(int designationId) {
        this.designationId = designationId;
    }

    public String getDesignationName() {
        return designationName;
    }

    public void setDesignationName(String designationName) {
        this.designationName = designationName;
    }

    public String getDepartmentName() {
        return departmentName;
    }

    public void setDepartmentName(String departmentName) {
        this.departmentName = departmentName;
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