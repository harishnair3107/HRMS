package services;

import dao.EventDAO;
import dto.*;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

public class AdminEventService {
    private final EventDAO dao = new EventDAO();

    public List<EventTypeDTO> types() throws SQLException { return dao.types(); }
    public List<EventDTO> events() throws SQLException { return dao.events(); }

    public void addType(String name, String color) throws SQLException {
        if (color == null || !color.matches("#[0-9a-fA-F]{6}"))
            throw new IllegalArgumentException("Choose a valid color.");
        dao.execute("{call sp_eventtype_insert(?,?)}", required(name, 50), color);
    }

    public void deleteType(int id) throws SQLException {
        if (dao.execute("{call sp_eventtype_delete(?)}", id) == 0)
            throw new IllegalArgumentException("This type is used by events, so it was not deleted.");
    }

    public void addEvent(String title, String date, int typeId) throws SQLException {
        dao.execute("{call sp_event_insert(?,?,?)}", required(title, 200), date(date), typeId);
    }

    public void updateEvent(int id, String title, String date, int typeId) throws SQLException {
        dao.execute("{call sp_event_update(?,?,?,?)}", id, required(title, 200), date(date), typeId);
    }

    public void toggle(int id) throws SQLException { dao.execute("{call sp_event_toggle(?)}", id); }
    public void deleteEvent(int id) throws SQLException { dao.execute("{call sp_event_delete(?)}", id); }

    private String required(String v, int max) {
        if (v == null || v.isBlank() || v.trim().length() > max)
            throw new IllegalArgumentException("Enter a name of up to " + max + " characters.");
        return v.trim();
    }

    private String date(String v) {
        try { return LocalDate.parse(v).toString(); }
        catch (RuntimeException e) { throw new IllegalArgumentException("Enter a valid date."); }
    }
}
