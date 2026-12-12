
package dto;

public class AdminFamilyDTO {
    private int familyDetailId;
    private int userId;
    private String name;
    private String relation;
    private String dateOfBirth;
    private String phone;

    public int getFamilyDetailId() { return familyDetailId; }
    public void setFamilyDetailId(int familyDetailId) { this.familyDetailId = familyDetailId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getRelation() { return relation; }
    public void setRelation(String relation) { this.relation = relation; }

    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}
