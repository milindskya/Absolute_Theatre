package com.absolutetheatre.controllers;

import com.absolutetheatre.config.DBConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import org.mindrot.jbcrypt.BCrypt;
import java.io.IOException;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Forward to the homepage where the auth panel lives
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. DEBUG: Prove the request reached the Servlet
        System.out.println("--- RegisterServlet: POST Request Received ---");

        // 2. Get parameters without trimming first to prevent NullPointerException
        String fNameRaw = req.getParameter("firstName");
        String lNameRaw = req.getParameter("lastName");
        String emailRaw = req.getParameter("email");
        String phoneRaw = req.getParameter("phone");
        String passRaw  = req.getParameter("password");
        String confRaw  = req.getParameter("confirmPassword");

        // 3. Null Check: If the HTML 'name' attributes don't match, these will be null
        if (fNameRaw == null || lNameRaw == null || emailRaw == null || passRaw == null) {
            System.out.println("ERROR: Form fields are missing. Check HTML name attributes.");
            req.setAttribute("error", "Invalid form submission.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        // 4. Safe to Trim
        String firstName = fNameRaw.trim();
        String lastName  = lNameRaw.trim();
        String fullName  = (firstName + " " + lastName).trim();
        String email     = emailRaw.trim();
        String phone     = (phoneRaw != null) ? phoneRaw.trim() : "";
        String password  = passRaw.trim();
        String confirm   = (confRaw != null) ? confRaw.trim() : "";

        // 5. Server-side validation
        String errorMsg = null;

        if (fullName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            errorMsg = "All required fields must be filled.";
        } else if (!fullName.matches("[a-zA-Z ]+")) {
            errorMsg = "Full name must contain letters only.";
        } else if (!password.equals(confirm)) {
            errorMsg = "Passwords do not match.";
        } else if (password.length() < 8) {
            errorMsg = "Password must be at least 8 characters.";
        }

        if (errorMsg != null) {
            System.out.println("Validation failed: " + errorMsg);
            req.setAttribute("error", errorMsg);
            req.setAttribute("authType", "register"); // Ensures the Register tab stays open
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        // 6. Database Operation
        System.out.println("Validation passed. Attempting to register: " + email);
        String hashed = BCrypt.hashpw(password, BCrypt.gensalt());
        String sql = "INSERT INTO users (full_name, email, phone, password, role) VALUES (?,?,?,?,?)";

        try (Connection conn = DBConfig.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setString(4, hashed);
            ps.setString(5, "CUSTOMER");
            
            ps.executeUpdate();
            
            System.out.println("Registration successful for: " + email);
            // Redirect to login tab with a success message
            resp.sendRedirect(req.getContextPath() + "/index.jsp?registered=true");

        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("Database Error: Duplicate email/phone");
            req.setAttribute("error", "An account with this email or phone already exists.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace(); // Log the actual error to the terminal
            req.setAttribute("error", "Database connection issue. Please try again.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }
}