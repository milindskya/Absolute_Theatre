package com.absolutetheatre.controllers;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	        throws IOException {
	    
	    // 1. Destroy the session on the server
	    HttpSession session = req.getSession(false);
	    if (session != null) {
	        session.invalidate();
	    }
	    
	    // 2. Clear your custom user_id cookie
	    // IMPORTANT: Path must match how it was created (usually context path)
	    Cookie cookie = new Cookie("user_id", "");
	    cookie.setMaxAge(0);
	    cookie.setPath(req.getContextPath()); // Use context path instead of "/"
	    resp.addCookie(cookie);
	    
	    // 3. Prevent browser caching of protected pages
	    // This ensures that hitting the 'Back' button doesn't show the dashboard
	    resp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
	    resp.setHeader("Pragma", "no-cache"); // HTTP 1.0
	    resp.setDateHeader("Expires", 0); // Proxies
	    
	    // 4. Redirect to login/home
	    resp.sendRedirect(req.getContextPath() + "");
	}
}