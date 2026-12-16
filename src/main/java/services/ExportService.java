package services;

import dao.ExportDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import utils.PdfTableWriter;
import utils.XlsxTableWriter;

/** Builds the table for a page and turns it into a PDF or Excel file. */
public class ExportService {

    public static class Report {
        final String title;
        final List<String> headers;
        final List<List<String>> rows;

        Report(String title, List<String> headers, List<List<String>> rows) {
            this.title = title;
            this.headers = headers;
            this.rows = rows;
        }
    }

    /** export type -> {title, stored procedure} */
    private static final Map<String, String[]> REPORTS = Map.of(
            "employees", new String[] { "Employees", "sp_export_employees" },
            "departments", new String[] { "Departments", "sp_export_departments" },
            "designations", new String[] { "Designations", "sp_export_designations" },
            "roles", new String[] { "Roles", "sp_export_roles" });

    private final ExportDAO dao = new ExportDAO();

    /** Returns null when the type is unknown. */
    public Report build(String type) throws SQLException {
        String[] report = type == null ? null : REPORTS.get(type);
        if (report == null) return null;
        ExportDAO.Table table = dao.fetch(report[1]);
        return new Report(report[0], table.headers, table.rows);
    }

    public byte[] toPdf(Report report) throws IOException {
        return PdfTableWriter.write(report.title, report.headers, report.rows);
    }

    public byte[] toExcel(Report report) throws IOException {
        return XlsxTableWriter.write(report.title, report.headers, report.rows);
    }
}
