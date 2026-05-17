package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/shows")
public class ShowsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String genre    = req.getParameter("genre");
        String fromDate = req.getParameter("from");
        String toDate   = req.getParameter("to");
        String search   = req.getParameter("search");

        List<Show> shows  = new ArrayList<>();
        List<String> genres = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
            "SELECT s.*, v.name AS venue_name FROM shows s " +
            "JOIN venues v ON s.venue_id = v.venue_id " +
            "WHERE s.status = 'ACTIVE' ");

        // ✅ Search condition added to SQL
        if (search != null && !search.trim().isEmpty()) {
            sql.append("AND (s.title LIKE ? OR s.genre LIKE ? " +
                       "OR s.description LIKE ? OR v.name LIKE ?) ");
        }
        if (genre != null && !genre.isEmpty()) {
            sql.append("AND s.genre = ? ");
        }
        if (fromDate != null && !fromDate.isEmpty()) {
            sql.append("AND s.show_date >= ? ");
        }
        if (toDate != null && !toDate.isEmpty()) {
            sql.append("AND s.show_date <= ? ");
        }
        sql.append("ORDER BY s.show_date ASC");

        try (Connection conn = DBConfig.getConnection()) {

            // Load genres for filter dropdown
            PreparedStatement genrePs = conn.prepareStatement(
                "SELECT DISTINCT genre FROM shows WHERE status = 'ACTIVE' ORDER BY genre");
            ResultSet genreRs = genrePs.executeQuery();
            while (genreRs.next()) genres.add(genreRs.getString("genre"));

            // Load shows with all filters
            PreparedStatement ps = conn.prepareStatement(sql.toString());
            int idx = 1;

            // ✅ Search params bound in correct order matching SQL
            if (search != null && !search.trim().isEmpty()) {
                String like = "%" + search.trim() + "%";
                ps.setString(idx++, like);
                ps.setString(idx++, like);
                ps.setString(idx++, like);
                ps.setString(idx++, like);
            }
            if (genre != null && !genre.isEmpty()) {
                ps.setString(idx++, genre);
            }
            if (fromDate != null && !fromDate.isEmpty()) {
                ps.setString(idx++, fromDate);
            }
            if (toDate != null && !toDate.isEmpty()) {
                ps.setString(idx++, toDate);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Show show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setTitle(rs.getString("title"));
                show.setGenre(rs.getString("genre"));
                show.setDescription(rs.getString("description"));
                show.setShowDate(rs.getDate("show_date"));
                show.setShowTime(rs.getTime("show_time"));
                show.setPrice(rs.getDouble("price"));
                show.setImageUrl(rs.getString("image_url"));
                show.setThumbnailUrl(rs.getString("thumbnail_url"));
                show.setVenueName(rs.getString("venue_name"));
                show.setStatus(rs.getString("status"));
                shows.add(show);
            }

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load shows.");
        }

        req.setAttribute("shows",        shows);
        req.setAttribute("genres",       genres);
        req.setAttribute("selectedGenre", genre);
        req.setAttribute("fromDate",     fromDate);
        req.setAttribute("toDate",       toDate);
        req.setAttribute("searchQuery",  search);
        req.getRequestDispatcher("/WEB-INF/pages/shows.jsp").forward(req, resp);
    }
}
