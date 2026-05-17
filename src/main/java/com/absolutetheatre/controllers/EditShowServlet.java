package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/adminShows/edit")
public class EditShowServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String showId      = req.getParameter("showId");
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

        if (showId == null || showId.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/adminShows");
            return;
        }

        String sql = "UPDATE shows SET title=?, genre=?, venue_id=?, description=?, " +
                "show_date=?, show_time=?, duration_min=?, price=?, " +
                "image_url=?, thumbnail_url=?, status=? WHERE show_id=?";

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
            ps.setString(11, status);
            ps.setInt(12, Integer.parseInt(showId));

            ps.executeUpdate();
            req.getSession().setAttribute("editSuccess", "Show updated successfully!");

        } catch (SQLException e) {
            req.getSession().setAttribute("editError", "Failed to update show.");
        } catch (IllegalArgumentException e) {
            req.getSession().setAttribute("editError", "Invalid date or time format.");
        }

        resp.sendRedirect(req.getContextPath() + "/adminShows");
    }
}