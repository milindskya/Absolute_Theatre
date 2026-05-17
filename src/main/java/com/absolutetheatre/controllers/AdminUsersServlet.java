package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/adminUsers")
public class AdminUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String search     = req.getParameter("search");
        String roleFilter = req.getParameter("role");

        List<Map<String, Object>> users = new ArrayList<>();

        try (Connection conn = DBConfig.getConnection()) {

            // Stats
            PreparedStatement ps1 = conn.prepareStatement(
                "SELECT COUNT(*) FROM users WHERE role='CUSTOMER'");
            ResultSet rs1 = ps1.executeQuery();
            int totalMembers = rs1.next() ? rs1.getInt(1) : 0;

            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT COUNT(*) FROM users WHERE role='CUSTOMER' " +
                "AND MONTH(created_at)=MONTH(CURDATE()) AND YEAR(created_at)=YEAR(CURDATE())");
            ResultSet rs2 = ps2.executeQuery();
            int newThisMonth = rs2.next() ? rs2.getInt(1) : 0;

            req.setAttribute("totalMembers", totalMembers);
            req.setAttribute("newThisMonth", newThisMonth);

            // Build users query with filters
            StringBuilder sql = new StringBuilder(
                "SELECT user_id, full_name, email, phone, role, is_locked, created_at " +
                "FROM users WHERE 1=1 ");

            if (search != null && !search.trim().isEmpty()) {
                sql.append("AND (full_name LIKE ? OR email LIKE ?) ");
            }
            if (roleFilter != null && !roleFilter.trim().isEmpty() && !roleFilter.equals("ALL")) {
                sql.append("AND role = ? ");
            }
            sql.append("ORDER BY created_at DESC");

            PreparedStatement ps = conn.prepareStatement(sql.toString());
            int idx = 1;
            if (search != null && !search.trim().isEmpty()) {
                ps.setString(idx++, "%" + search.trim() + "%");
                ps.setString(idx++, "%" + search.trim() + "%");
            }
            if (roleFilter != null && !roleFilter.trim().isEmpty() && !roleFilter.equals("ALL")) {
                ps.setString(idx++, roleFilter);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> u = new HashMap<>();
                u.put("userId",    rs.getInt("user_id"));
                u.put("fullName",  rs.getString("full_name"));
                u.put("email",     rs.getString("email"));
                u.put("phone",     rs.getString("phone"));
                u.put("role",      rs.getString("role"));
                u.put("isLocked",  rs.getBoolean("is_locked"));
                u.put("createdAt", rs.getDate("created_at"));
                users.add(u);
            }

        } catch (SQLException e) {
            req.setAttribute("error", "Could not load users data.");
        }

        req.setAttribute("users",      users);
        req.setAttribute("search",     search);
        req.setAttribute("roleFilter", roleFilter);
        req.getRequestDispatcher("/WEB-INF/pages/adminUsers.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        String userId = req.getParameter("userId");

        if (userId == null || action == null) {
            resp.sendRedirect(req.getContextPath() + "/adminUsers");
            return;
        }

        try (Connection conn = DBConfig.getConnection()) {
            if ("lock".equals(action)) {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE users SET is_locked=1 WHERE user_id=?");
                ps.setInt(1, Integer.parseInt(userId));
                ps.executeUpdate();
                req.getSession().setAttribute("userMsg", "User account locked.");
            } else if ("unlock".equals(action)) {
                PreparedStatement ps = conn.prepareStatement(
                    "UPDATE users SET is_locked=0, login_attempts=0 WHERE user_id=?");
                ps.setInt(1, Integer.parseInt(userId));
                ps.executeUpdate();
                req.getSession().setAttribute("userMsg", "User account unlocked.");
            }
        } catch (SQLException e) {
            req.getSession().setAttribute("userError", "Action failed. Please try again.");
        }

        resp.sendRedirect(req.getContextPath() + "/adminUsers");
    }
}
