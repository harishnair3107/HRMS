package dao;

import dto.*;
import utils.DBConnection;
import java.sql.*;
import java.util.*;

public class EventDAO {
    public List<EventTypeDTO> types() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall("{call sp_eventtype_list()}");
             ResultSet r = s.executeQuery()) {
            List<EventTypeDTO> list = new ArrayList<>();
            while (r.next())
                list.add(new EventTypeDTO(r.getInt("Id"), r.getString("Name"), r.getString("Color")));
            return list;
        }
    }

    public List<EventDTO> events() throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall("{call sp_event_list()}");
             ResultSet r = s.executeQuery()) {
            List<EventDTO> list = new ArrayList<>();
            while (r.next())
                list.add(new EventDTO(r.getInt("Id"), r.getString("Title"), r.getString("EventDate"),
                    r.getInt("EventTypeId"), r.getString("Status"), r.getString("TypeName"),
                    r.getString("Color")));
            return list;
        }
    }

    /** Runs a stored procedure that changes data and returns the affected row count. */
    public int execute(String call, Object... args) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall(call)) {
            for (int i = 0; i < args.length; i++) s.setObject(i + 1, args[i]);
            return s.executeUpdate();
        }
    }
}
