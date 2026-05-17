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
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fNameRaw = req.getParameter("firstName");
        String lNameRaw = req.getParameter("lastName");
        String emailRaw = req.getParameter("email");
        String phoneRaw = req.getParameter("phone");
        String passRaw  = req.getParameter("password");
        String confRaw  = req.getParameter("confirmPassword");

        // Null check
        if (fNameRaw == null || lNameRaw == null || emailRaw == null || passRaw == null) {
            req.setAttribute("error", "Invalid form submission. Please fill all fields.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

        String firstName = fNameRaw.trim();
        String lastName  = lNameRaw.trim();
        String fullName  = (firstName + " " + lastName).trim();
        String email     = emailRaw.trim();
        String phone     = (phoneRaw != null) ? phoneRaw.trim() : "";
        String password  = passRaw.trim();
        String confirm   = (confRaw != null) ? confRaw.trim() : "";

        // Validation — specific messages for each check
        String errorMsg = null;

        if (firstName.isEmpty() || lastName.isEmpty()) {
            errorMsg = "First name and last name are required.";
        } else if (!firstName.matches("[a-zA-Z]+") || !lastName.matches("[a-zA-Z]+")) {
            errorMsg = "Name must contain letters only — no numbers or special characters.";
        } else if (email.isEmpty()) {
            errorMsg = "Email address is required.";
        } else if (!email.matches("^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$")) {
            errorMsg = "Please enter a valid email address (e.g. name@example.com).";
        } else if (phone.isEmpty()) {
            errorMsg = "Phone number is required.";
        } else if (!phone.matches("^[+]?[0-9]{7,15}$")) {
            errorMsg = "Please enter a valid phone number.";
        } else if (password.isEmpty()) {
            errorMsg = "Password is required.";
        } else if (password.length() < 8) {
            errorMsg = "Password must be at least 8 characters long.";
        } else if (!password.matches(".*[A-Za-z].*") || !password.matches(".*[0-9].*")) {
            errorMsg = "Password must contain at least one letter and one number.";
        } else if (confirm.isEmpty()) {
            errorMsg = "Please confirm your password.";
        } else if (!password.equals(confirm)) {
            errorMsg = "Passwords do not match. Please try again.";
        }

        if (errorMsg != null) {
            req.setAttribute("error", errorMsg);
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
            return;
        }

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

            // Redirect to home with registered flag — auth panel will auto-open signin tab
            resp.sendRedirect(req.getContextPath() + "/?registered=true");

        } catch (SQLIntegrityConstraintViolationException e) {
            req.setAttribute("error", "An account with this email or phone number already exists. Try signing in instead.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("error", "Something went wrong on our end. Please try again.");
            req.setAttribute("authType", "register");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }
}