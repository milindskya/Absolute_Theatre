package com.absolutetheatre.model;

public class Seat {
    private int seatId;
    private int venueId;
    private String rowLabel;
    private int seatNumber;
    private String seatType;

    public Seat() {}

    public int getSeatId() { return seatId; }
    public void setSeatId(int id) { this.seatId = id; }

    public int getVenueId() { return venueId; }
    public void setVenueId(int v) { this.venueId = v; }

    public String getRowLabel() { return rowLabel; }
    public void setRowLabel(String r) { this.rowLabel = r; }

    public int getSeatNumber() { return seatNumber; }
    public void setSeatNumber(int n) { this.seatNumber = n; }

    public String getSeatType() { return seatType; }
    public void setSeatType(String t) { this.seatType = t; }
}