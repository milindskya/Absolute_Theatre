package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/booking/confirm")
public class BookingConfirmServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User user = (User) req.getSession().getAttribute("loggedUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("bookingShow") == null) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        Show show        = (Show) session.getAttribute("bookingShow");
        String[] seatIds = (String[]) session.getAttribute("bookingSeatIds");
        double total     = (double) session.getAttribute("bookingTotal");

        Connection conn = null;
        try {
            conn = DBConfig.getConnection();
            conn.setAutoCommit(false);

            // 1. Create booking
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO bookings (user_id, show_id, total_amount, status) VALUES (?,?,?,?)",
                Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, user.getUserId());
            ps.setInt(2, show.getShowId());
            ps.setDouble(3, total);
            ps.setString(4, "CONFIRMED");
            ps.executeUpdate();

            ResultSet keys = ps.getGeneratedKeys();
            if (!keys.next()) throw new SQLException("Failed to get booking ID");
            int bookingId = keys.getInt(1);

            // 2. Insert booking items for each seat
            for (String seatIdStr : seatIds) {
                PreparedStatement ps2 = conn.prepareStatement(
                    "INSERT INTO booking_items (booking_id, seat_id, price_paid) VALUES (?,?,?)");
                ps2.setInt(1, bookingId);
                ps2.setInt(2, Integer.parseInt(seatIdStr));
                ps2.setDouble(3, show.getPrice());
                ps2.executeUpdate();
            }

            conn.commit();

            // 3. Clear booking session data
            session.removeAttribute("bookingShow");
            session.removeAttribute("bookingSeats");
            session.removeAttribute("bookingTotal");
            session.removeAttribute("bookingSeatIds");

            // 4. Forward to confirmation page
            req.setAttribute("bookingId", bookingId);
            req.setAttribute("show", show);
            req.setAttribute("seatCount", seatIds.length);
            req.setAttribute("total", total);
            req.getRequestDispatcher("/WEB-INF/pages/bookingConfirmed.jsp").forward(req, resp);

        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            req.setAttribute("error", "Booking failed. Please try again.");
            req.getRequestDispatcher("/WEB-INF/pages/bookingStep3.jsp").forward(req, resp);
        } finally {
            if (conn != null) {
                try { conn.setAutoCommit(true); conn.close(); } catch (SQLException e) { e.printStackTrace(); }
            }
        }
    }
}