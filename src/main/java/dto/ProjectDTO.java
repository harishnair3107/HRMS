package dto;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class ProjectDTO {
    private int projectId;
    private String projectName;
    private String clientName;
    private String description;
    private Timestamp startDate;
    private Timestamp endDate;
    private String priority;
    private BigDecimal projectValue;
    private String priceType;
    private String filePath;
    private String logoPath;
    private String status;
    private String managerName;

  
    public ProjectDTO() {}

 
    public ProjectDTO(int projectId, String projectName, String clientName, String description,
                      Timestamp startDate, Timestamp endDate, String priority, BigDecimal projectValue,
                      String priceType, String filePath, String logoPath, String status, String managerName)
{
        this.projectId = projectId;
        this.projectName = projectName;
        this.clientName = clientName;
        this.description = description;
        this.startDate = startDate;
        this.endDate = endDate;
        this.priority = priority;
        this.projectValue = projectValue;
        this.priceType = priceType;
        this.filePath = filePath;
        this.logoPath = logoPath;
        this.status = status;
        this.managerName = managerName;
    }

    public int getProjectId() { return projectId; }
    public void setProjectId(int projectId) { this.projectId = projectId; }

    public String getProjectName() { return projectName; }
    public void setProjectName(String projectName) { this.projectName = projectName; }

    public String getClientName() { return clientName; }
    public void setClientName(String clientName) { this.clientName = clientName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Timestamp getStartDate() { return startDate; }
    public void setStartDate(Timestamp startDate) { this.startDate = startDate; }

    public Timestamp getEndDate() { return endDate; }
    public void setEndDate(Timestamp endDate) { this.endDate = endDate; }

    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }

    public BigDecimal getProjectValue() { return projectValue; }
    public void setProjectValue(BigDecimal projectValue) { this.projectValue = projectValue; }

    public String getPriceType() { return priceType; }
    public void setPriceType(String priceType) { this.priceType = priceType; }

    public String getFilePath() { return filePath; }
    public void setFilePath(String filePath) { this.filePath = filePath; }

    public String getLogoPath() { return logoPath; }
    public void setLogoPath(String logoPath) { this.logoPath = logoPath; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getManagerName() { return managerName; }
    public void setManagerName(String managerName) { this.managerName = managerName; }
}
