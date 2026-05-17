package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Show> nowPlaying = new ArrayList<>();

        String sql = "SELECT s.*, v.name AS venue_name FROM shows s " +
                     "JOIN venues v ON s.venue_id = v.venue_id " +
                     "WHERE s.status = 'ACTIVE' AND s.show_date >= CURDATE() " +
                     "ORDER BY s.show_date ASC LIMIT 3";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Show show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setTitle(rs.getString("title"));
                show.setGenre(rs.getString("genre"));
                show.setShowDate(rs.getDate("show_date"));
                show.setImageUrl(rs.getString("image_url"));
                show.setThumbnailUrl(rs.getString("thumbnail_url"));
                show.setVenueName(rs.getString("venue_name"));
                nowPlaying.add(show);
            }

        } catch (SQLException e) {
            // silently fail — page still loads without shows
        }

        req.setAttribute("nowPlaying", nowPlaying);
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }
}
