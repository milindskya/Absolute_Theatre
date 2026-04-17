package com.absolutetheatre.model;

public class BookingItem {
    private int itemId;
    private int bookingId;
    private int seatId;
    private double pricePaid;

    public BookingItem() {}

    public int getItemId() { return itemId; }
    public void setItemId(int id) { this.itemId = id; }

    public int getBookingId() { return bookingId; }
    public void setBookingId(int b) { this.bookingId = b; }

    public int getSeatId() { return seatId; }
    public void setSeatId(int s) { this.seatId = s; }

    public double getPricePaid() { return pricePaid; }
    public void setPricePaid(double p) { this.pricePaid = p; }
}