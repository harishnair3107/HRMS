package dto;

public class EventTypeDTO {
    private final int id;
    private final String name, color;
    public EventTypeDTO(int id, String name, String color) { this.id = id; this.name = name; this.color = color; }
    public int getId() { return id; }
    public String getName() { return name; }
    public String getColor() { return color; }
}
