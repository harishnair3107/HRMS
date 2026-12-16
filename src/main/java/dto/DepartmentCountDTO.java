package dto;

public class DepartmentCountDTO {
    private final String departmentName;
    private final int employeeCount;

    public DepartmentCountDTO(String departmentName, int employeeCount) {
        this.departmentName = departmentName;
        this.employeeCount = employeeCount;
    }
    public String getDepartmentName() { return departmentName; }
    public int getEmployeeCount() { return employeeCount; }
}
