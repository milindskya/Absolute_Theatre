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

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/webapp/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();

        String sql = "SELECT * FROM users WHERE email = ?";
        
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, email);
            
            try (ResultSet rs = ps.executeQuery()) {
                // Check if a user with this email exists
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    System.out.println("Check ID PASs");
                    // Verify the entered password against the hashed password in the DB
                    if (BCrypt.checkpw(password, storedHash)) {
                        
                        // 1. Password is correct. Get the whole user object.
                        User loggedInUser = mapUser(rs);
                        
                        // 2. Start session and save the user object
                        HttpSession session = req.getSession(true);
                        session.setAttribute("loggedUser", loggedInUser);
                        
                        // 3. Role-based login dispatcher
                        if ("ADMIN".equals(loggedInUser.getRole())) {
                        	System.out.println("Redirect to Admin Dash");
                            resp.sendRedirect(req.getContextPath() + "/adminDashboard");
                        } else {
                            resp.sendRedirect(req.getContextPath() + ""); 
                        }
                        
                    } else {
                        // Wrong password
                        req.setAttribute("error", "Invalid email or password.");
                        req.getRequestDispatcher("/WEB-INF/pages/index.jsp").forward(req, resp);
                    }
                } else {
                    // Email not found in database (use generic error for security)
                    req.setAttribute("error", "Invalid email or password.");
                    req.getRequestDispatcher("/WEB-INF/pages/index.jsp").forward(req, resp);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
            req.setAttribute("error", "Database error occurred. Please try again.");
            req.getRequestDispatcher("/WEB-INF/pages/index.jsp").forward(req, resp);
        }
    }

    // Clean helper method to populate your User object
    private User mapUser(ResultSet rs) throws SQLException {
        User u = new User();
        u.setUserId(rs.getInt("user_id"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setPhone(rs.getString("phone")); 
        u.setRole(rs.getString("role"));
        return u;
    }
}