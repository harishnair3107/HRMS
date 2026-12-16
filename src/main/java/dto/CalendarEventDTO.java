package dto;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

public class CalendarEventDTO {
    private final int id, typeId;
    private final String title, color;
    private final LocalDate date;

    public CalendarEventDTO(int id, String title, LocalDate date, int typeId, String color) {
        this.id = id; this.title = title; this.date = date; this.typeId = typeId; this.color = color;
    }
    public int getId() { return id; }
    public String getTitle() { return title; }
    public LocalDate getDate() { return date; }
    public int getTypeId() { return typeId; }
    public String getColor() { return color; }
    public String getDisplayDate() {
        return date.format(DateTimeFormatter.ofPattern("dd MMM yyyy", Locale.ENGLISH));
    }
}
