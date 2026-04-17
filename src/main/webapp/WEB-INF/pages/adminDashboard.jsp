<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.absolutetheatre.model.User" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    User adminUser = (User) session.getAttribute("loggedUser");
    
    // Redirect to login if the user is not logged in or is not an admin
    if (adminUser == null || !"ADMIN".equals(adminUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/index.jsp?error=Unauthorized");
        return; 
    }
    
    String today = LocalDate.now().format(DateTimeFormatter.ofPattern("MMM dd, yyyy")).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>

<div class="admin-layout">

    <!-- ====== SIDEBAR ====== -->
    <aside class="admin-sidebar">
        <div class="admin-sidebar-brand">
            <h2>Absolute Theatre</h2>
            <span>Admin Portal</span>
        </div>

        <ul class="admin-nav">
            <li>
                <a href="${pageContext.request.contextPath}/adminDashboard" class="active">
                    <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                        <rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/>
                    </svg>
                    Dashboard
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/adminShows">
                    <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <polygon points="23 7 16 12 23 17 23 7"/>
                        <rect x="1" y="5" width="15" height="14" rx="2"/>
                    </svg>
                    Shows
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/adminBookings">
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
                <a href="${pageContext.request.contextPath}/adminUsers">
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
                <a href="${pageContext.request.contextPath}/adminVenues">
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
            <p class="admin-name"><%= adminUser != null ? adminUser.getFullName() : "Admin" %></p>
            <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
        </div>
    </aside>

    <!-- ====== MAIN ====== -->
    <div class="admin-main">

        <!-- Top Bar -->
        <div class="admin-topbar">
            <span class="admin-topbar-title">Dashboard</span>
            <div class="admin-topbar-right">
                <span class="admin-date"><%= today %></span>
                <div class="admin-topbar-icons">
                    <button class="admin-icon-btn" title="Calendar">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <rect x="3" y="4" width="18" height="18" rx="2"/>
                            <line x1="16" y1="2" x2="16" y2="6"/>
                            <line x1="8" y1="2" x2="8" y2="6"/>
                            <line x1="3" y1="10" x2="21" y2="10"/>
                        </svg>
                    </button>
                    <button class="admin-icon-btn" title="Notifications">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
                            <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
                        </svg>
                    </button>
                    <button class="admin-icon-btn" title="Settings">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <circle cx="12" cy="12" r="3"/>
                            <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06
                            a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09
                            A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83
                            l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09
                            A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83
                            l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09
                            a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83
                            l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09
                            a1.65 1.65 0 0 0-1.51 1z"/>
                        </svg>
                    </button>
                </div>
            </div>
        </div>

        <!-- Dashboard Body -->
        <div class="admin-body">

            <!-- Error -->
            <c:if test="${not empty error}">
                <div class="admin-error">${error}</div>
            </c:if>

            <!-- Stat Cards -->
            <div class="stat-cards">
                <div class="stat-card">
                    <p class="stat-label">Total Bookings</p>
                    <p class="stat-value">${monthlyBookings}</p>
                </div>
                <div class="stat-card">
                    <p class="stat-label">Active Shows</p>
                    <p class="stat-value">${activeShows}</p>
                </div>
                <div class="stat-card">
                    <p class="stat-label">Registered Users</p>
                    <p class="stat-value">${totalUsers}</p>
                </div>
                <div class="stat-card">
                    <p class="stat-label">Monthly Revenue</p>
                    <p class="stat-value small">NPR<br>${totalRevenue}</p>
                </div>
            </div>

            <!-- Recent Bookings -->
            <div class="admin-bookings-section">
                <div class="admin-section-header">
                    <h2>Recent Bookings</h2>
                    <span>Showing Latest 10</span>
                </div>
                <table class="bookings-table">
                    <thead>
                        <tr>
                            <th>Booking ID</th>
                            <th>Customer</th>
                            <th>Show</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty recentBookings}">
                                <tr>
                                    <td colspan="6" style="text-align:center;color:var(--clr-muted);padding:32px 0;">
                                        No bookings yet.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="b" items="${recentBookings}">
                                    <tr>
                                        <td class="booking-id">#AB-${b.bookingId}</td>
                                        <td class="customer-name">${b.customerName}</td>
                                        <td>${b.showTitle}</td>
                                        <td>${b.bookedAt}</td>
                                        <td>
                                            <span class="status-badge
                                                <c:choose>
                                                    <c:when test="${b.status == 'CONFIRMED'}">confirmed</c:when>
                                                    <c:when test="${b.status == 'CANCELLED'}">cancelled</c:when>
                                                    <c:otherwise>pending</c:otherwise>
                                                </c:choose>">
                                                ${b.status}
                                            </span>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/adminBookings?id=${b.bookingId}"
                                               class="action-link">VIEW</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

            <!-- Upcoming Shows Panel -->
            <div class="admin-upcoming">
                <div class="admin-section-header">
                    <h2>Upcoming Shows</h2>
                </div>
                <c:choose>
                    <c:when test="${empty upcomingShows}">
                        <p style="color:var(--clr-muted);font-size:0.85rem;">No upcoming shows.</p>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="show" items="${upcomingShows}">
                            <div class="upcoming-show-card">
                                <c:choose>
                                    <c:when test="${not empty show.imageUrl}">
                                        <img src="${pageContext.request.contextPath}/${show.imageUrl}"
                                             alt="${show.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="upcoming-show-img-placeholder">NO IMAGE</div>
                                    </c:otherwise>
                                </c:choose>
                                <p class="show-meta">${show.showDate} — ${show.venueName}</p>
                                <h3>${show.title}</h3>
                                <a href="${pageContext.request.contextPath}/adminShows?id=${show.showId}"
                                   class="manage-link">Manage -></a>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>

        </div><!-- end admin-body -->
    </div><!-- end admin-main -->
</div><!-- end admin-layout -->

<!-- FAB -->
<button class="admin-fab" title="Add Show"
        onclick="window.location='${pageContext.request.contextPath}/adminShows/form'">+</button>

</body>
</html>