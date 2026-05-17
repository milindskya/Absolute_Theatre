package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/adminBookings")
public class AdminBookingsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String search    = req.getParameter("search");
        String showFilter  = req.getParameter("showId");
        String statusFilter = req.getParameter("status");

        List<Map<String, Object>> bookings = new ArrayList<>();
        List<Map<String, Object>> shows    = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {

            // Stats
            PreparedStatement ps1 = conn.prepareStatement(
                "SELECT COALESCE(SUM(total_amount),0) FROM bookings WHERE status='CONFIRMED'");
            ResultSet rs1 = ps1.executeQuery();
            double totalRevenue = rs1.next() ? rs1.getDouble(1) : 0;

            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT COUNT(*) FROM bookings WHERE status='CONFIRMED'");
            ResultSet rs2 = ps2.executeQuery();
            int activeBookings = rs2.next() ? rs2.getInt(1) : 0;

            PreparedStatement ps3 = conn.prepareStatement(
                "SELECT COUNT(DISTINCT show_id) FROM bookings WHERE status='CONFIRMED'");
            ResultSet rs3 = ps3.executeQuery();
            int acrossShows = rs3.next() ? rs3.getInt(1) : 0;

            req.setAttribute("totalRevenue", totalRevenue);
            req.setAttribute("activeBookings", activeBookings);
            req.setAttribute("acrossShows", acrossShows);

            // Load shows for filter dropdown
            PreparedStatement psShows = conn.prepareStatement(
                "SELECT show_id, title FROM shows ORDER BY title");
            ResultSet rsShows = psShows.executeQuery();
            while (rsShows.next()) {
                Map<String, Object> s = new HashMap<>();
                s.put("showId", rsShows.getInt("show_id"));
                s.put("title",  rsShows.getString("title"));
                shows.add(s);
            }

            // Build bookings query with filters
            StringBuilder sql = new StringBuilder(
                "SELECT b.booking_id, b.total_amount, b.status, b.booked_at, " +
                "u.full_name, u.email, " +
                "s.title AS show_title, s.show_date, s.show_time, " +
                "GROUP_CONCAT(CONCAT(se.row_label, se.seat_number) ORDER BY se.row_label, se.seat_number SEPARATOR ', ') AS seats " +
                "FROM bookings b " +
                "JOIN users u ON b.user_id = u.user_id " +
                "JOIN shows s ON b.show_id = s.show_id " +
                "LEFT JOIN booking_items bi ON b.booking_id = bi.booking_id " +
                "LEFT JOIN seats se ON bi.seat_id = se.seat_id " +
                "WHERE 1=1 ");

            if (search != null && !search.trim().isEmpty()) {
                sql.append("AND (u.full_name LIKE ? OR CAST(b.booking_id AS CHAR) LIKE ?) ");
            }
            if (showFilter != null && !showFilter.trim().isEmpty()) {
                sql.append("AND b.show_id = ? ");
            }
            if (statusFilter != null && !statusFilter.trim().isEmpty()) {
                sql.append("AND b.status = ? ");
            }
            sql.append("GROUP BY b.booking_id ORDER BY b.booked_at DESC");

            PreparedStatement ps = conn.prepareStatement(sql.toString());
            int idx = 1;
            if (search != null && !search.trim().isEmpty()) {
                ps.setString(idx++, "%" + search.trim() + "%");
                ps.setString(idx++, "%" + search.trim() + "%");
            }
            if (showFilter != null && !showFilter.trim().isEmpty()) {
                ps.setInt(idx++, Integer.parseInt(showFilter));
            }
            if (statusFilter != null && !statusFilter.trim().isEmpty()) {
                ps.setString(idx++, statusFilter);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> b = new HashMap<>();
                b.put("bookingId",   rs.getInt("booking_id"));
                b.put("fullName",    rs.getString("full_name"));
                b.put("email",       rs.getString("email"));
                b.put("showTitle",   rs.getString("show_title"));
                b.put("showDate",    rs.getDate("show_date"));
                b.put("showTime",    rs.getTime("show_time"));
                b.put("seats",       rs.getString("seats"));
                b.put("totalAmount", rs.getDouble("total_amount"));
                b.put("status",      rs.getString("status"));
                b.put("bookedAt",    rs.getDate("booked_at"));
                bookings.add(b);
            }

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load bookings data.");
        }

        req.setAttribute("bookings", bookings);
        req.setAttribute("shows",    shows);
        req.setAttribute("search",   search);
        req.setAttribute("showFilter",   showFilter);
        req.setAttribute("statusFilter", statusFilter);
        req.getRequestDispatcher("/WEB-INF/pages/adminBookings.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String bookingId = req.getParameter("bookingId");
        String newStatus = req.getParameter("status");

        if (bookingId != null && newStatus != null) {
            try (Connection conn = DBConfig.getConnection();
                 PreparedStatement ps = conn.prepareStatement(
                     "UPDATE bookings SET status=? WHERE booking_id=?")) {
                ps.setString(1, newStatus);
                ps.setInt(2, Integer.parseInt(bookingId));
                ps.executeUpdate();
                req.getSession().setAttribute("bookingMsg", "Booking #" + bookingId + " updated to " + newStatus + ".");
            } catch (SQLException e) {
                req.getSession().setAttribute("bookingError", "Failed to update booking.");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/adminBookings");
    }
}
