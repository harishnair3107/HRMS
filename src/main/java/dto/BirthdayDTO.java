package dto;

public class BirthdayDTO {
    private final String fullName;
    private final String profilePicture;
    private final String designation;

    public BirthdayDTO(String fullName, String profilePicture, String designation) {
        this.fullName = fullName;
        this.profilePicture = profilePicture;
        this.designation = designation;
    }
    public String getFullName() { return fullName; }
    public String getProfilePicture() { return profilePicture; }
    public String getDesignation() { return designation; }
}
