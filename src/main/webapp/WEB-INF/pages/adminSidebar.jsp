<%@ page import="com.absolutetheatre.model.User" %>
<%
    User _adminUser = (User) session.getAttribute("loggedUser");
    String _currentUri = request.getRequestURI();
%>
<aside class="admin-sidebar">
    <div class="admin-sidebar-brand">
        <h2>Absolute Theatre</h2>
        <span>Admin Portal</span>
    </div>
    <ul class="admin-nav">
        <li>
            <a href="${pageContext.request.contextPath}/adminDashboard"
               class="<%= _currentUri.contains("adminDashboard") ? "active" : "" %>">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                    <rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/>
                </svg>
                Dashboard
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/adminShows"
               class="<%= _currentUri.contains("adminShows") ? "active" : "" %>">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <polygon points="23 7 16 12 23 17 23 7"/>
                    <rect x="1" y="5" width="15" height="14" rx="2"/>
                </svg>
                Shows
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/adminBookings"
               class="<%= _currentUri.contains("adminBookings") ? "active" : "" %>">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <polyline points="14 2 14 8 20 8"/>
                    <line x1="16" y1="13" x2="8" y2="13"/>
                    <line x1="16" y1="17" x2="8" y2="17"/>
                    <polyline points="10 9 9 9 8 9"/>
                </svg>
                Bookings
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/adminUsers"
               class="<%= _currentUri.contains("adminUsers") ? "active" : "" %>">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                Users
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/adminVenues"
               class="<%= _currentUri.contains("adminVenues") ? "active" : "" %>">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                    <circle cx="12" cy="10" r="3"/>
                </svg>
                Venues
            </a>
        </li>
        <li>
            <a href="#">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <line x1="18" y1="20" x2="18" y2="10"/>
                    <line x1="12" y1="20" x2="12" y2="4"/>
                    <line x1="6" y1="20" x2="6" y2="14"/>
                </svg>
                Reports
            </a>
        </li>
    </ul>
    <div class="admin-sidebar-footer">
        <p class="logged-label">Logged in as</p>
        <p class="admin-name"><%= _adminUser != null ? _adminUser.getFullName() : "Admin" %></p>
        <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
    </div>
</aside>
