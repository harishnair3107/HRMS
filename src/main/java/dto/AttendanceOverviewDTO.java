package dto;

public class AttendanceOverviewDTO {
    private final int present;
    private final int halfDay;
    private final int absent;

    public AttendanceOverviewDTO(int present, int halfDay, int absent) {
        this.present = present;
        this.halfDay = halfDay;
        this.absent = absent;
    }
    public int getPresent() { return present; }
    public int getHalfDay() { return halfDay; }
    public int getAbsent() { return absent; }

    private static int pct(int part, int total) { return total == 0 ? 0 : Math.round(part * 100f / total); }
    public int getTotal() { return present + halfDay + absent; }
    public int getPresentPercent() { return pct(present, getTotal()); }
    public int getHalfDayPercent() { return pct(halfDay, getTotal()); }
    public int getAbsentPercent() { return pct(absent, getTotal()); }
}
