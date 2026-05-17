package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Venue;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/adminVenues")
public class AdminVenuesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Venue> venues = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                 "SELECT * FROM venues ORDER BY name");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Venue v = new Venue();
                v.setVenueId(rs.getInt("venue_id"));
                v.setName(rs.getString("name"));
                v.setDescription(rs.getString("description"));
                v.setCapacity(rs.getInt("capacity"));
                v.setImageUrl(rs.getString("image_url"));
                venues.add(v);
            }

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load venues.");
        }

        req.setAttribute("venues", venues);
        req.getRequestDispatcher("/WEB-INF/pages/adminVenues.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action      = req.getParameter("action");
        String venueIdStr  = req.getParameter("venueId");
        String name        = req.getParameter("name");
        String description = req.getParameter("description");
        String capacityStr = req.getParameter("capacity");
        String imageUrl    = req.getParameter("imageUrl");

        try (Connection conn = DBConfig.getConnection()) {

            if ("add".equals(action)) {
                if (name == null || name.trim().isEmpty()) {
                    req.getSession().setAttribute("venueError", "Venue name is required.");
                } else {
                    PreparedStatement ps = conn.prepareStatement(
                        "INSERT INTO venues (name, description, capacity, image_url) VALUES (?,?,?,?)");
                    ps.setString(1, name.trim());
                    ps.setString(2, description != null ? description.trim() : "");
                    ps.setInt(3, capacityStr != null && !capacityStr.isEmpty()
                                 ? Integer.parseInt(capacityStr) : 0);
                    ps.setString(4, imageUrl != null ? imageUrl.trim() : "");
                    ps.executeUpdate();
                    req.getSession().setAttribute("venueMsg", "Venue \"" + name.trim() + "\" added successfully!");
                }

            } else if ("edit".equals(action) && venueIdStr != null) {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE venues SET name=?, description=?, capacity=?, image_url=? WHERE venue_id=?");
                ps.setString(1, name != null ? name.trim() : "");
                ps.setString(2, description != null ? description.trim() : "");
                ps.setInt(3, capacityStr != null && !capacityStr.isEmpty()
                             ? Integer.parseInt(capacityStr) : 0);
                ps.setString(4, imageUrl != null ? imageUrl.trim() : "");
                ps.setInt(5, Integer.parseInt(venueIdStr));
                ps.executeUpdate();
                req.getSession().setAttribute("venueMsg", "Venue updated successfully!");

            } else if ("delete".equals(action) && venueIdStr != null) {
                PreparedStatement ps = conn.prepareStatement(
                    "DELETE FROM venues WHERE venue_id=?");
                ps.setInt(1, Integer.parseInt(venueIdStr));
                ps.executeUpdate();
                req.getSession().setAttribute("venueMsg", "Venue deleted.");
            }

        } catch (SQLException e) {
            req.getSession().setAttribute("venueError", "Operation failed. Please try again.");
        }

        resp.sendRedirect(req.getContextPath() + "/adminVenues");
    }
}
