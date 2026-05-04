package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/adminShows/delete")
public class DeleteShowServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String showId = req.getParameter("showId");

        if (showId == null || showId.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/adminShows");
            return;
        }

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                     "DELETE FROM shows WHERE show_id = ?")) {

            ps.setInt(1, Integer.parseInt(showId));
            ps.executeUpdate();
            req.getSession().setAttribute("editSuccess", "Show deleted successfully!");

        } catch (SQLException e) {
            req.getSession().setAttribute("editError", "Could not delete show. It may have existing bookings.");
        }

        resp.sendRedirect(req.getContextPath() + "/adminShows");
    }
}