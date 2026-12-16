package dto;

public class TrainerDTO {
    private final int id;
    private final String firstName;
    private final String lastName;
    private final String role;
    private final String email;
    private final String description;
    private final String status;
    private final long phone;
    private final String picture;

    public TrainerDTO(int id, String firstName, String lastName, String role, String email, String description, String status, long phone, String picture) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.role = role;
        this.email = email;
        this.description = description;
        this.status = status;
        this.phone = phone;
        this.picture = picture;
    }
    public int getId() { return id; }
    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
    public String getRole() { return role; }
    public String getEmail() { return email; }
    public String getDescription() { return description; }
    public String getStatus() { return status; }
    public long getPhone() { return phone; }
    public String getPicture() { return picture; }
}
