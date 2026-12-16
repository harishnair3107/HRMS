package utils;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Writes a table to a multi-page A4 landscape PDF without any library. */
public final class PdfTableWriter {

    private static final Charset WIN = Charset.forName("windows-1252");
    private static final float PAGE_W = 842, PAGE_H = 595, MARGIN = 36;
    private static final float ROW_H = 14, HEAD_H = 16, FONT = 8, CHAR_W = FONT * 0.55f;

    private PdfTableWriter() { }

    public static byte[] write(String title, List<String> headers, List<List<String>> rows) throws IOException {
        int cols = headers.size();
        float usable = PAGE_W - 2 * MARGIN;
        float[] width = widths(headers, rows, usable);
        float tableTop = PAGE_H - MARGIN - 30;
        int perPage = (int) ((tableTop - HEAD_H - (MARGIN + 20)) / ROW_H);
        int pages = Math.max(1, (rows.size() + perPage - 1) / perPage);

        ByteArrayOutputStream out = new ByteArrayOutputStream();
        List<Integer> offsets = new ArrayList<>();
        out.write("%PDF-1.4\n".getBytes(StandardCharsets.US_ASCII));

        StringBuilder kids = new StringBuilder();
        for (int p = 0; p < pages; p++) kids.append(5 + 2 * p).append(" 0 R ");
        object(out, offsets, "<< /Type /Catalog /Pages 2 0 R >>");
        object(out, offsets, "<< /Type /Pages /Kids [" + kids + "] /Count " + pages + " >>");
        object(out, offsets, "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>");
        object(out, offsets, "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>");

        for (int p = 0; p < pages; p++) {
            StringBuilder c = new StringBuilder();
            text(c, "F2", 12, MARGIN, PAGE_H - MARGIN - 12, title);
            c.append("0.90 g ").append(f(MARGIN)).append(' ').append(f(tableTop - HEAD_H)).append(' ')
                    .append(f(usable)).append(' ').append(f(HEAD_H)).append(" re f 0 g\n");
            float x = MARGIN;
            for (int i = 0; i < cols; i++) {
                text(c, "F2", FONT, x + 3, tableTop - 11, fit(headers.get(i), width[i]));
                x += width[i];
            }
            int from = p * perPage, to = Math.min(rows.size(), from + perPage);
            for (int r = from; r < to; r++) {
                float top = tableTop - HEAD_H - (r - from) * ROW_H;
                x = MARGIN;
                List<String> row = rows.get(r);
                for (int i = 0; i < cols; i++) {
                    text(c, "F1", FONT, x + 3, top - 10, fit(i < row.size() ? row.get(i) : "", width[i]));
                    x += width[i];
                }
                c.append("0.85 G 0.5 w ").append(f(MARGIN)).append(' ').append(f(top - ROW_H)).append(" m ")
                        .append(f(MARGIN + usable)).append(' ').append(f(top - ROW_H)).append(" l S\n");
            }
            text(c, "F1", FONT, PAGE_W / 2 - 30, MARGIN - 12, "Page " + (p + 1) + " of " + pages);

            object(out, offsets, "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 842 595] "
                    + "/Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents " + (6 + 2 * p) + " 0 R >>");
            byte[] content = c.toString().getBytes(WIN);
            offsets.add(out.size());
            out.write(((offsets.size()) + " 0 obj\n<< /Length " + content.length + " >>\nstream\n")
                    .getBytes(StandardCharsets.US_ASCII));
            out.write(content);
            out.write("\nendstream\nendobj\n".getBytes(StandardCharsets.US_ASCII));
        }

        int xref = out.size();
        StringBuilder x = new StringBuilder("xref\n0 " + (offsets.size() + 1) + "\n0000000000 65535 f \n");
        for (int off : offsets) x.append(String.format(Locale.ROOT, "%010d 00000 n \n", off));
        x.append("trailer\n<< /Size ").append(offsets.size() + 1).append(" /Root 1 0 R >>\nstartxref\n")
                .append(xref).append("\n%%EOF\n");
        out.write(x.toString().getBytes(StandardCharsets.US_ASCII));
        return out.toByteArray();
    }

    private static void object(ByteArrayOutputStream out, List<Integer> offsets, String body) throws IOException {
        offsets.add(out.size());
        out.write((offsets.size() + " 0 obj\n" + body + "\nendobj\n").getBytes(StandardCharsets.US_ASCII));
    }

    private static void text(StringBuilder c, String font, float size, float x, float y, String s) {
        c.append("BT /").append(font).append(' ').append(f(size)).append(" Tf ")
                .append(f(x)).append(' ').append(f(y)).append(" Td (").append(escape(s)).append(") Tj ET\n");
    }

    private static String escape(String s) {
        StringBuilder b = new StringBuilder();
        for (char ch : s.toCharArray()) {
            if (ch == '\\' || ch == '(' || ch == ')') b.append('\\').append(ch);
            else if (ch < 32) b.append(' ');
            else b.append(ch);
        }
        return b.toString();
    }

    private static String fit(String s, float colWidth) {
        if (s == null) return "";
        int max = Math.max(1, (int) ((colWidth - 6) / CHAR_W));
        return s.length() <= max ? s : s.substring(0, Math.max(0, max - 3)) + "...";
    }

    private static float[] widths(List<String> headers, List<List<String>> rows, float usable) {
        int cols = headers.size();
        float[] weight = new float[cols];
        float sum = 0;
        for (int i = 0; i < cols; i++) {
            int longest = headers.get(i).length();
            for (List<String> row : rows)
                if (i < row.size() && row.get(i) != null) longest = Math.max(longest, row.get(i).length());
            weight[i] = Math.max(6, Math.min(40, longest));
            sum += weight[i];
        }
        for (int i = 0; i < cols; i++) weight[i] = usable * weight[i] / sum;
        return weight;
    }

    private static String f(float v) { return String.format(Locale.ROOT, "%.2f", v); }
}
