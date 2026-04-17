package com.absolutetheatre.model;

public class Venue {
    private int venueId;
    private String name;
    private String description;
    private int capacity;
    private String imageUrl;

    public Venue() {}

    public int getVenueId() { return venueId; }
    public void setVenueId(int id) { this.venueId = id; }

    public String getName() { return name; }
    public void setName(String n) { this.name = n; }

    public String getDescription() { return description; }
    public void setDescription(String d) { this.description = d; }

    public int getCapacity() { return capacity; }
    public void setCapacity(int c) { this.capacity = c; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String url) { this.imageUrl = url; }
}