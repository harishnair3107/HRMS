package dto;

import java.util.Date;

public class TodayAttendanceDTO {

    private Date date;
    private Date checkIn;
    private Date lunchIn;
    private Date lunchOut;
    private Date checkOut;

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    public Date getCheckIn() {
        return checkIn;
    }

    public void setCheckIn(Date checkIn) {
        this.checkIn = checkIn;
    }

    public Date getLunchIn() {
        return lunchIn;
    }

    public void setLunchIn(Date lunchIn) {
        this.lunchIn = lunchIn;
    }

    public Date getLunchOut() {
        return lunchOut;
    }

    public void setLunchOut(Date lunchOut) {
        this.lunchOut = lunchOut;
    }

    public Date getCheckOut() {
        return checkOut;
    }

    public void setCheckOut(Date checkOut) {
        this.checkOut = checkOut;
    }
}
