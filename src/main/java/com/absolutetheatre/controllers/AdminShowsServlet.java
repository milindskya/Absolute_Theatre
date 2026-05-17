package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import com.absolutetheatre.model.Venue;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.sql.Date;
import java.util.*;

@WebServlet("/adminShows")
public class AdminShowsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Show> shows = new ArrayList<>();
        List<Venue> venues = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {

            // Load all venues for the dropdown
            PreparedStatement vps = conn.prepareStatement(
                "SELECT * FROM venues ORDER BY name");
            ResultSet vrs = vps.executeQuery();
            while (vrs.next()) {
                Venue v = new Venue();
                v.setVenueId(vrs.getInt("venue_id"));
                v.setName(vrs.getString("name"));
                venues.add(v);
            }

            // Load all current shows
            PreparedStatement ps = conn.prepareStatement(
            	    "SELECT s.*, v.name AS venue_name FROM shows s " +
            	    "JOIN venues v ON s.venue_id = v.venue_id " +
            	    "ORDER BY s.show_date DESC");
            	ResultSet rs = ps.executeQuery();
            	while (rs.next()) {
            	    Show show = new Show();
            	    show.setShowId(rs.getInt("show_id"));
            	    show.setTitle(rs.getString("title"));
            	    show.setGenre(rs.getString("genre"));
            	    show.setDescription(rs.getString("description"));
            	    show.setShowDate(rs.getDate("show_date"));
            	    show.setShowTime(rs.getTime("show_time"));
            	    show.setDurationMin(rs.getInt("duration_min"));
            	    show.setPrice(rs.getDouble("price"));
            	    show.setImageUrl(rs.getString("image_url"));
            	    show.setThumbnailUrl(rs.getString("thumbnail_url"));
            	    show.setStatus(rs.getString("status"));
            	    show.setVenueId(rs.getInt("venue_id"));
            	    show.setVenueName(rs.getString("venue_name"));
            	    shows.add(show);
            	}

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load shows data.");
        }

        req.setAttribute("shows", shows);
        req.setAttribute("venues", venues);
        req.getRequestDispatcher("/WEB-INF/pages/adminShows.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String title       = req.getParameter("title");
        String genre       = req.getParameter("genre");
        String venueId     = req.getParameter("venueId");
        String description = req.getParameter("description");
        String showDate    = req.getParameter("showDate");
        String showTime    = req.getParameter("showTime");
        String duration    = req.getParameter("duration");
        String price       = req.getParameter("price");
        String imageUrl    = req.getParameter("imageUrl");
        String thumbnailUrl = req.getParameter("thumbnailUrl");
        String status      = req.getParameter("status");

        // Basic validation
        if (title == null || title.trim().isEmpty() ||
            genre == null || genre.trim().isEmpty() ||
            venueId == null || venueId.trim().isEmpty() ||
            showDate == null || showDate.trim().isEmpty() ||
            showTime == null || showTime.trim().isEmpty() ||
            price == null || price.trim().isEmpty()) {

            req.setAttribute("formError", "Please fill in all required fields.");
            doGet(req, resp);
            return;
        }

        String sql = "INSERT INTO shows (title, genre, venue_id, description, show_date, " +
                "show_time, duration_min, price, image_url, thumbnail_url, status) " +
                "VALUES (?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

        	ps.setString(1, title.trim());
        	ps.setString(2, genre.trim());
        	ps.setInt(3, Integer.parseInt(venueId));
        	ps.setString(4, description != null ? description.trim() : "");
        	ps.setDate(5, Date.valueOf(showDate));
        	ps.setTime(6, Time.valueOf(showTime + ":00"));
        	ps.setInt(7, duration != null && !duration.isEmpty() ? Integer.parseInt(duration) : 0);
        	ps.setDouble(8, Double.parseDouble(price));
        	ps.setString(9, imageUrl != null ? imageUrl.trim() : "");
        	ps.setString(10, thumbnailUrl != null ? thumbnailUrl.trim() : "");
        	ps.setString(11, status != null ? status : "DRAFT");
        	
            ps.executeUpdate();
            req.setAttribute("formSuccess", "Show added successfully!");

        } catch (SQLException e) {
            req.setAttribute("formError", "Failed to add show. Please try again.");
        } catch (IllegalArgumentException e) {
            req.setAttribute("formError", "Invalid date or time format.");
        }

        doGet(req, resp);
    }
}