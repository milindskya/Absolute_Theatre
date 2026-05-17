package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import com.absolutetheatre.model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import org.mindrot.jbcrypt.BCrypt;
import java.io.IOException;
import java.sql.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final int MAX_ATTEMPTS = 5;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String emailRaw = req.getParameter("email");
        String passRaw  = req.getParameter("password");

        // Null / empty checks
        if (emailRaw == null || emailRaw.trim().isEmpty()) {
            req.setAttribute("error", "Please enter your email address.");
            req.setAttribute("authType", "login");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        if (passRaw == null || passRaw.trim().isEmpty()) {
            req.setAttribute("error", "Please enter your password.");
            req.setAttribute("authType", "login");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        String email    = emailRaw.trim();
        String password = passRaw.trim();

        // Email format check
        if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            req.setAttribute("error", "Please enter a valid email address.");
            req.setAttribute("authType", "login");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                boolean locked   = rs.getBoolean("is_locked");
                int attempts     = rs.getInt("login_attempts");
                String storedHash = rs.getString("password");

                // Account locked
                if (locked) {
                    req.setAttribute("error",
                        "Your account has been locked after too many failed attempts. " +
                        "Please contact support to unlock it.");
                    req.setAttribute("authType", "login");
                    req.getRequestDispatcher("/index.jsp").forward(req, resp);
                    return;
                }

                // Check password
                if (BCrypt.checkpw(password, storedHash)) {
                    // Success — reset attempts
                    resetAttempts(conn, email);

                    User loggedInUser = mapUser(rs);
                    HttpSession session = req.getSession(true);
                    session.setAttribute("loggedUser", loggedInUser);
                    session.setMaxInactiveInterval(30 * 60);

                    if ("ADMIN".equals(loggedInUser.getRole())) {
                        resp.sendRedirect(req.getContextPath() + "/adminDashboard");
                    } else {
                        resp.sendRedirect(req.getContextPath() + "/");
                    }

                } else {
                    // Wrong password
                    int newAttempts = attempts + 1;
                    int remaining   = MAX_ATTEMPTS - newAttempts;

                    if (newAttempts >= MAX_ATTEMPTS) {
                        lockAccount(conn, email);
                        req.setAttribute("error",
                            "Too many failed login attempts. Your account has been locked. " +
                            "Please contact support.");
                    } else {
                        incrementAttempts(conn, email, newAttempts);
                        req.setAttribute("error",
                            "Incorrect password. " + remaining +
                            " attempt" + (remaining == 1 ? "" : "s") + " remaining before your account is locked.");
                    }
                    req.setAttribute("authType", "login");
                    req.getRequestDispatcher("/index.jsp").forward(req, resp);
                }

            } else {
                // Email not found — use generic message for security
                req.setAttribute("error",
                    "No account found with that email address. " +
                    "Please check your email or create a new account.");
                req.setAttribute("authType", "login");
                req.getRequestDispatcher("/index.jsp").forward(req, resp);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Something went wrong. Please try again in a moment.");
            req.setAttribute("authType", "login");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }

    private User mapUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setUserId(rs.getInt("user_id"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setPhone(rs.getString("phone"));
        u.setRole(rs.getString("role"));
        return u;
    }

    private void resetAttempts(Connection conn, String email) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET login_attempts=0, is_locked=0 WHERE email=?")) {
            ps.setString(1, email);
            ps.executeUpdate();
        }
    }

    private void incrementAttempts(Connection conn, String email, int n) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET login_attempts=? WHERE email=?")) {
            ps.setInt(1, n);
            ps.setString(2, email);
            ps.executeUpdate();
        }
    }

    private void lockAccount(Connection conn, String email) throws SQLException {
        try (PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET is_locked=1 WHERE email=?")) {
            ps.setString(1, email);
            ps.executeUpdate();
        }
    }
}