package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import com.absolutetheatre.model.Venue;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/show")
public class ShowDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        Show show = null;
        Venue venue = null;
        List<Show> relatedShows = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {

            // Load main show with venue info
            PreparedStatement ps = conn.prepareStatement(
                "SELECT s.*, v.name AS venue_name, v.description AS venue_desc, " +
                "v.capacity AS venue_capacity " +
                "FROM shows s JOIN venues v ON s.venue_id = v.venue_id " +
                "WHERE s.show_id = ?");
            ps.setInt(1, Integer.parseInt(idParam));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                show = new Show();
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

                venue = new Venue();
                venue.setVenueId(rs.getInt("venue_id"));
                venue.setName(rs.getString("venue_name"));
                venue.setDescription(rs.getString("venue_desc"));
                venue.setCapacity(rs.getInt("venue_capacity"));
            }

            // Load 3 related shows (same genre first)
            if (show != null) {
                PreparedStatement ps2 = conn.prepareStatement(
                    "SELECT s.*, v.name AS venue_name FROM shows s " +
                    "JOIN venues v ON s.venue_id = v.venue_id " +
                    "WHERE s.status = 'ACTIVE' AND s.show_id != ? " +
                    "AND s.genre = ? LIMIT 3");
                ps2.setInt(1, show.getShowId());
                ps2.setString(2, show.getGenre());
                ResultSet rs2 = ps2.executeQuery();

                while (rs2.next()) {
                    Show related = new Show();
                    related.setShowId(rs2.getInt("show_id"));
                    related.setTitle(rs2.getString("title"));
                    related.setGenre(rs2.getString("genre"));
                    related.setShowDate(rs2.getDate("show_date"));
                    related.setImageUrl(rs2.getString("image_url"));
                    related.setThumbnailUrl(rs2.getString("thumbnail_url"));
                    related.setVenueName(rs2.getString("venue_name"));
                    relatedShows.add(related);
                }

                // Fill remaining slots with other shows
                if (relatedShows.size() < 3) {
                    PreparedStatement ps3 = conn.prepareStatement(
                        "SELECT s.*, v.name AS venue_name FROM shows s " +
                        "JOIN venues v ON s.venue_id = v.venue_id " +
                        "WHERE s.status = 'ACTIVE' AND s.show_id != ? " +
                        "AND s.genre != ? LIMIT ?");
                    ps3.setInt(1, show.getShowId());
                    ps3.setString(2, show.getGenre());
                    ps3.setInt(3, 3 - relatedShows.size());
                    ResultSet rs3 = ps3.executeQuery();
                    while (rs3.next()) {
                        Show related = new Show();
                        related.setShowId(rs3.getInt("show_id"));
                        related.setTitle(rs3.getString("title"));
                        related.setGenre(rs3.getString("genre"));
                        related.setShowDate(rs3.getDate("show_date"));
                        related.setImageUrl(rs3.getString("image_url"));
                        related.setThumbnailUrl(rs3.getString("thumbnail_url"));
                        related.setVenueName(rs3.getString("venue_name"));
                        relatedShows.add(related);
                    }
                }
            }

        } catch (SQLException | NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        if (show == null) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        req.setAttribute("show", show);
        req.setAttribute("venue", venue);
        req.setAttribute("relatedShows", relatedShows);
        req.getRequestDispatcher("/WEB-INF/pages/showDetail.jsp").forward(req, resp);
    }
}
