package com.absolutetheatre.model;

import java.sql.Timestamp;

public class User {
    private int userId;
    private String fullName;
    private String email;
    private String phone;
    private String password;
    private String role; // "CUSTOMER" or "ADMIN"
    private boolean isLocked;
    private int loginAttempts;
    private Timestamp createdAt;

    // Constructors
    public User() {}

    public User(String fullName, String email, String phone, String password, String role) {
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.password = password;
        this.role = role;
    }

    // Getters and Setters
    public int getUserId() { return userId; }
    public void setUserId(int id) { this.userId = id; }

    public String getFullName() { return fullName; }
    public void setFullName(String n) { this.fullName = n; }

    public String getEmail() { return email; }
    public void setEmail(String e) { this.email = e; }

    public String getPhone() { return phone; }
    public void setPhone(String p) { this.phone = p; }

    public String getPassword() { return password; }
    public void setPassword(String pw) { this.password = pw; }

    public String getRole() { return role; }
    public void setRole(String r) { this.role = r; }

    public boolean isLocked() { return isLocked; }
    public void setLocked(boolean locked) { this.isLocked = locked; }

    public int getLoginAttempts() { return loginAttempts; }
    public void setLoginAttempts(int a) { this.loginAttempts = a; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp t) { this.createdAt = t; }
}