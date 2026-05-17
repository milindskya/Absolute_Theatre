package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/booking/review")
public class BookingReviewServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User user = (User) req.getSession().getAttribute("loggedUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/");
            return;
        }

        String showIdParam   = req.getParameter("showId");
        String[] seatIdParams = req.getParameterValues("seatIds");

        if (showIdParam == null || seatIdParams == null || seatIdParams.length == 0) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        Show show = null;
        List<Map<String, Object>> selectedSeats = new ArrayList<>();
        double total = 0;

        try (Connection conn = DBConfig.getConnection()) {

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
                show.setThumbnailUrl(rs.getString("thumbnail_url"));
                show.setVenueName(rs.getString("venue_name"));
            }

            if (show == null) {
                resp.sendRedirect(req.getContextPath() + "/shows");
                return;
            }

            for (String seatIdStr : seatIdParams) {
                PreparedStatement ps2 = conn.prepareStatement(
                    "SELECT * FROM seats WHERE seat_id = ?");
                ps2.setInt(1, Integer.parseInt(seatIdStr));
                ResultSet rs2 = ps2.executeQuery();
                if (rs2.next()) {
                    Map<String, Object> seat = new HashMap<>();
                    seat.put("seatId", rs2.getInt("seat_id"));
                    seat.put("rowLabel", rs2.getString("row_label"));
                    seat.put("seatNumber", rs2.getInt("seat_number"));
                    seat.put("seatType", rs2.getString("seat_type"));
                    seat.put("price", show.getPrice());
                    selectedSeats.add(seat);
                    total += show.getPrice();
                }
            }

        } catch (SQLException e) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        // Store in session for checkout step
        HttpSession session = req.getSession();
        session.setAttribute("bookingShow", show);
        session.setAttribute("bookingSeats", selectedSeats);
        session.setAttribute("bookingTotal", total);
        session.setAttribute("bookingSeatIds", seatIdParams);

        req.setAttribute("show", show);
        req.setAttribute("selectedSeats", selectedSeats);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/WEB-INF/pages/bookingStep3.jsp").forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Allow GET for back navigation using session data
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("bookingShow") == null) {
            resp.sendRedirect(req.getContextPath() + "/shows");
            return;
        }

        req.setAttribute("show",          session.getAttribute("bookingShow"));
        req.setAttribute("selectedSeats", session.getAttribute("bookingSeats"));
        req.setAttribute("total",         session.getAttribute("bookingTotal"));
        req.getRequestDispatcher("/WEB-INF/pages/bookingStep3.jsp").forward(req, resp);
    }
}