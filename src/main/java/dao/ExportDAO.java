package dao;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import utils.DBConnection;

public class ExportDAO {

    public static class Table {
        public final List<String> headers = new ArrayList<>();
        public final List<List<String>> rows = new ArrayList<>();
    }

    /** Runs an export stored procedure; the column names of its result become the headers. */
    public Table fetch(String procedureName) throws SQLException {
        // procedureName always comes from the fixed list in ExportService, never from the request
        try (Connection c = DBConnection.getConnection();
             CallableStatement s = c.prepareCall("{call " + procedureName + "()}");
             ResultSet r = s.executeQuery()) {
            Table table = new Table();
            ResultSetMetaData meta = r.getMetaData();
            int cols = meta.getColumnCount();
            for (int i = 1; i <= cols; i++) table.headers.add(meta.getColumnLabel(i));
            while (r.next()) {
                List<String> row = new ArrayList<>(cols);
                for (int i = 1; i <= cols; i++) {
                    String v = r.getString(i);
                    row.add(v == null ? "" : v);
                }
                table.rows.add(row);
            }
            return table;
        }
    }
}
