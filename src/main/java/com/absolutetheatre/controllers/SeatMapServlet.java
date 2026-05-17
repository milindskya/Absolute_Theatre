package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/booking/seats")
public class SeatMapServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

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
        List<Map<String, Object>> seats = new ArrayList<>();
        Set<Integer> bookedSeatIds = new HashSet<>();

        try (Connection conn = DBConfig.getConnection()) {

            // Load show
            PreparedStatement ps = conn.prepareStatement(
                "SELECT s.*, v.name AS venue_name FROM shows s " +
                "JOIN venues v ON s.venue_id = v.venue_id WHERE s.show_id = ?");
            ps.setInt(1, Integer.parseInt(showIdParam));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                show = new Show();
                show.setShowId(rs.getInt("show_id"));
                show.setTitle(rs.getString("title"));
                show.setGenre(rs.getString("genre"));
                show.setShowDate(rs.getDate("show_date"));
                show.setShowTime(rs.getTime("show_time"));
                show.setPrice(rs.getDouble("price"));
                show.setVenueId(rs.getInt("venue_id"));
                show.setVenueName(rs.getString("venue_name"));
            }

            if (show == null) {
                resp.sendRedirect(req.getContextPath() + "/shows");
                return;
            }

            // Get already booked seats for this show
            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT bi.seat_id FROM booking_items bi " +
                "JOIN bookings b ON bi.booking_id = b.booking_id " +
                "WHERE b.show_id = ? AND b.status != 'CANCELLED'");
            ps2.setInt(1, show.getShowId());
            ResultSet rs2 = ps2.executeQuery();
            while (rs2.next()) bookedSeatIds.add(rs2.getInt("seat_id"));

            // Load all seats for this venue
            PreparedStatement ps3 = conn.prepareStatement(
                "SELECT * FROM seats WHERE venue_id = ? ORDER BY row_label, seat_number");
            ps3.setInt(1, show.getVenueId());
            ResultSet rs3 = ps3.executeQuery();
            while (rs3.next()) {
                Map<String, Object> seat = new HashMap<>();
                seat.put("seatId", rs3.getInt("seat_id"));
                seat.put("rowLabel", rs3.getString("row_label"));
                seat.put("seatNumber", rs3.getInt("seat_number"));
                seat.put("seatType", rs3.getString("seat_type"));
                seat.put("booked", bookedSeatIds.contains(rs3.getInt("seat_id")));
                seats.add(seat);
            }

        } catch (SQLException e) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        req.setAttribute("show", show);
        req.setAttribute("seats", seats);
        req.getRequestDispatcher("/WEB-INF/pages/bookingStep2.jsp").forward(req, resp);
    }
}