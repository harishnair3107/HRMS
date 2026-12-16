package dto;

public class EventDTO {
    private final int id, typeId;
    private final String title, date, status, typeName, color;

    public EventDTO(int id, String title, String date, int typeId, String status, String typeName, String color) {
        this.id = id; this.title = title; this.date = date; this.typeId = typeId;
        this.status = status; this.typeName = typeName; this.color = color;
    }
    public int getId() { return id; }
    public int getTypeId() { return typeId; }
    public String getTitle() { return title; }
    public String getDate() { return date; }
    public String getStatus() { return status; }
    public String getTypeName() { return typeName; }
    public String getColor() { return color; }
}
