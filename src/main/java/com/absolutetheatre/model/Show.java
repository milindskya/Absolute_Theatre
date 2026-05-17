package com.absolutetheatre.model;

import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;

public class Show {
    private int showId;
    private String title;
    private String genre;
    private String description;
    private Date showDate;
    private Time showTime;
    private int durationMin;
    private double price;
    private int venueId;
    private String imageUrl;
    private String status;
    private Timestamp createdAt;
    private String venueName; // for JOIN queries
    private String thumbnailUrl;

    public Show() {}

    public int getShowId() { return showId; }
    public void setShowId(int id) { this.showId = id; }

    public String getTitle() { return title; }
    public void setTitle(String t) { this.title = t; }

    public String getGenre() { return genre; }
    public void setGenre(String g) { this.genre = g; }

    public String getDescription() { return description; }
    public void setDescription(String d) { this.description = d; }

    public Date getShowDate() { return showDate; }
    public void setShowDate(Date d) { this.showDate = d; }

    public Time getShowTime() { return showTime; }
    public void setShowTime(Time t) { this.showTime = t; }

    public int getDurationMin() { return durationMin; }
    public void setDurationMin(int d) { this.durationMin = d; }

    public double getPrice() { return price; }
    public void setPrice(double p) { this.price = p; }

    public int getVenueId() { return venueId; }
    public void setVenueId(int v) { this.venueId = v; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String url) { this.imageUrl = url; }

    public String getStatus() { return status; }
    public void setStatus(String s) { this.status = s; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp t) { this.createdAt = t; }

    public String getVenueName() { return venueName; }
    public void setVenueName(String v) { this.venueName = v; }
    
    public String getThumbnailUrl() { return thumbnailUrl; }
    public void setThumbnailUrl(String url) { this.thumbnailUrl = url; }
}