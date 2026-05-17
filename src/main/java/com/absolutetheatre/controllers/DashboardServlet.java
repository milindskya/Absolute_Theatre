package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import com.absolutetheatre.model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User user = (User) req.getSession().getAttribute("loggedUser");

        List<Show> upcomingShows = new ArrayList<>();
        String sql = "SELECT s.*, v.name AS venue_name FROM shows s " +
                     "JOIN venues v ON s.venue_id = v.venue_id " +
                     "WHERE s.show_date >= CURDATE() AND s.status = 'ACTIVE' " +
                     "ORDER BY s.show_date LIMIT 6";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Show show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setTitle(rs.getString("title"));
                show.setGenre(rs.getString("genre"));
                show.setShowDate(rs.getDate("show_date"));
                show.setShowTime(rs.getTime("show_time"));
                show.setPrice(rs.getDouble("price"));
                show.setImageUrl(rs.getString("image_url"));
                show.setThumbnailUrl(rs.getString("thumbnail_url"));
                show.setVenueName(rs.getString("venue_name"));
                upcomingShows.add(show);
            }
        } catch (SQLException e) {
            req.setAttribute("error", "Could not load shows.");
        }

        req.setAttribute("upcomingShows", upcomingShows);
        req.setAttribute("user", user);
        req.getRequestDispatcher("/WEB-INF/pages/dashboard.jsp").forward(req, resp);
    }
}
