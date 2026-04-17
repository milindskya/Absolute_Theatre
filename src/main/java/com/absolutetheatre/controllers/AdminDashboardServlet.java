package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.Show;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try (Connection conn = DBConfig.getConnection()) {

            // Total customers
            PreparedStatement ps1 = conn.prepareStatement(
                "SELECT COUNT(*) FROM users WHERE role = 'CUSTOMER'");
            ResultSet rs1 = ps1.executeQuery();
            int totalUsers = rs1.next() ? rs1.getInt(1) : 0;

            // Active shows
            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT COUNT(*) FROM shows WHERE status = 'ACTIVE'");
            ResultSet rs2 = ps2.executeQuery();
            int activeShows = rs2.next() ? rs2.getInt(1) : 0;

            // Bookings this month
            PreparedStatement ps3 = conn.prepareStatement(
                "SELECT COUNT(*) FROM bookings WHERE MONTH(booked_at) = MONTH(CURDATE())");
            ResultSet rs3 = ps3.executeQuery();
            int monthlyBookings = rs3.next() ? rs3.getInt(1) : 0;

            // Total revenue
            PreparedStatement ps4 = conn.prepareStatement(
                "SELECT COALESCE(SUM(total_amount), 0) FROM bookings WHERE status = 'CONFIRMED'");
            ResultSet rs4 = ps4.executeQuery();
            double totalRevenue = rs4.next() ? rs4.getDouble(1) : 0;

            // Recent bookings (latest 10)
            List<Map<String, Object>> recentBookings = new ArrayList<>();
            PreparedStatement ps5 = conn.prepareStatement(
                "SELECT b.booking_id, b.status, b.booked_at, " +
                "u.full_name AS customer_name, s.title AS show_title " +
                "FROM bookings b " +
                "JOIN users u ON b.user_id = u.user_id " +
                "JOIN shows s ON b.show_id = s.show_id " +
                "ORDER BY b.booked_at DESC LIMIT 10");
            ResultSet rs5 = ps5.executeQuery();
            while (rs5.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("bookingId",    rs5.getInt("booking_id"));
                row.put("customerName", rs5.getString("customer_name"));
                row.put("showTitle",    rs5.getString("show_title"));
                row.put("bookedAt",     rs5.getDate("booked_at"));
                row.put("status",       rs5.getString("status"));
                recentBookings.add(row);
            }

            // Upcoming shows (next 3)
            List<Show> upcomingShows = new ArrayList<>();
            PreparedStatement ps6 = conn.prepareStatement(
                "SELECT s.*, v.name AS venue_name FROM shows s " +
                "JOIN venues v ON s.venue_id = v.venue_id " +
                "WHERE s.show_date >= CURDATE() AND s.status = 'ACTIVE' " +
                "ORDER BY s.show_date ASC LIMIT 3");
            ResultSet rs6 = ps6.executeQuery();
            while (rs6.next()) {
                Show show = new Show();
                show.setShowId(rs6.getInt("show_id"));
                show.setTitle(rs6.getString("title"));
                show.setShowDate(rs6.getDate("show_date"));
                show.setImageUrl(rs6.getString("image_url"));
                show.setVenueName(rs6.getString("venue_name"));
                upcomingShows.add(show);
            }

            req.setAttribute("totalUsers",      totalUsers);
            req.setAttribute("activeShows",     activeShows);
            req.setAttribute("monthlyBookings", monthlyBookings);
            req.setAttribute("totalRevenue",    totalRevenue);
            req.setAttribute("recentBookings",  recentBookings);
            req.setAttribute("upcomingShows",   upcomingShows);

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load dashboard data.");
        }

        req.getRequestDispatcher("/WEB-INF/pages/adminDashboard.jsp").forward(req, resp);
    }
}