
package dto;

public class DesignationDTO {

    private int designationId;
    private String name;

    public DesignationDTO() {
    }

    public DesignationDTO(int designationId, String name) {
        this.designationId = designationId;
        this.name = name;
    }

    public int getDesignationId() {
        return designationId;
    }

    public void setDesignationId(int designationId) {
        this.designationId = designationId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
