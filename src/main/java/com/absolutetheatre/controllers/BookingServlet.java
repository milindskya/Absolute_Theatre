package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/booking")
public class BookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Must be logged in
        User user = (User) req.getSession().getAttribute("loggedUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }

        String showIdParam = req.getParameter("showId");
        if (showIdParam == null) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        Show show = null;
        Venue venue = null;

        try (Connection conn = DBConfig.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT s.*, v.name AS venue_name, v.venue_id AS vid " +
                "FROM shows s JOIN venues v ON s.venue_id = v.venue_id " +
                "WHERE s.show_id = ?");
            ps.setInt(1, Integer.parseInt(showIdParam));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setTitle(rs.getString("title"));
                show.setGenre(rs.getString("genre"));
                show.setDescription(rs.getString("description"));
                show.setShowDate(rs.getDate("show_date"));
                show.setShowTime(rs.getTime("show_time"));
                show.setPrice(rs.getDouble("price"));
                show.setThumbnailUrl(rs.getString("thumbnail_url"));
                show.setImageUrl(rs.getString("image_url"));
                show.setVenueId(rs.getInt("venue_id"));
                show.setVenueName(rs.getString("venue_name"));

                venue = new Venue();
                venue.setVenueId(rs.getInt("vid"));
                venue.setName(rs.getString("venue_name"));
            }
        } catch (SQLException e) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        if (show == null) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        req.setAttribute("show", show);
        req.setAttribute("venue", venue);
        req.getRequestDispatcher("/WEB-INF/pages/bookingStep1.jsp").forward(req, resp);
    }
}