package com.absolutetheatre.model;

import java.sql.Timestamp;

public class Booking {
    private int bookingId;
    private int userId;
    private int showId;
    private double totalAmount;
    private String status;
    private Timestamp bookedAt;

    public Booking() {}

    public int getBookingId() { return bookingId; }
    public void setBookingId(int id) { this.bookingId = id; }

    public int getUserId() { return userId; }
    public void setUserId(int u) { this.userId = u; }

    public int getShowId() { return showId; }
    public void setShowId(int s) { this.showId = s; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double t) { this.totalAmount = t; }

    public String getStatus() { return status; }
    public void setStatus(String s) { this.status = s; }

    public Timestamp getBookedAt() { return bookedAt; }
    public void setBookedAt(Timestamp t) { this.bookedAt = t; }
}