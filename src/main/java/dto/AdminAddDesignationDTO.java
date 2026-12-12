
package dto;

public class AdminAddDesignationDTO {

    private int departmentId;
    private String name;
    private String status;
    private String createdBy;

    public AdminAddDesignationDTO() {
    }

    public AdminAddDesignationDTO(int departmentId, String name,
                                  String status, String createdBy) {
        this.departmentId = departmentId;
        this.name = name;
        this.status = status;
        this.createdBy = createdBy;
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

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }
}
