<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.absolutetheatre.model.User" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%
    User adminUser = (User) session.getAttribute("loggedUser");
    if (adminUser == null || !"ADMIN".equals(adminUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }
    String today = LocalDate.now().format(DateTimeFormatter.ofPattern("MMM dd, yyyy")).toUpperCase();
    String bookingMsg   = (String) session.getAttribute("bookingMsg");
    String bookingError = (String) session.getAttribute("bookingError");
    if (bookingMsg   != null) session.removeAttribute("bookingMsg");
    if (bookingError != null) session.removeAttribute("bookingError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookings | Absolute Theatre Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
<div class="admin-layout">

    <%@ include file="adminSidebar.jsp" %>

    <div class="admin-main">
        <!-- Top Bar -->
        <div class="admin-topbar">
            <span class="admin-topbar-title">Bookings</span>
            <div class="admin-topbar-right">
                <span class="admin-date"><%= today %></span>
                <%@ include file="adminTopbarIcons.jsp" %>
            </div>
        </div>

        <div style="padding:32px;">

            <!-- Page Header -->
            <div style="margin-bottom:32px;">
                <h1 style="font-family:var(--font-display);font-size:2rem;font-weight:700;margin-bottom:8px;">
                    Bookings Management
                </h1>
                <p style="color:var(--clr-muted);font-size:0.88rem;">
                    Oversee all box office transactions, manage ticket statuses, and resolve booking inquiries.
                </p>
            </div>

            <!-- Flash messages -->
            <% if (bookingMsg != null) { %>
                <div class="form-alert success" style="margin-bottom:24px;"><%= bookingMsg %></div>
            <% } %>
            <% if (bookingError != null) { %>
                <div class="form-alert error" style="margin-bottom:24px;"><%= bookingError %></div>
            <% } %>
            <c:if test="${not empty error}">
                <div class="form-alert error" style="margin-bottom:24px;">${error}</div>
            </c:if>

            <!-- Stat Cards -->
            <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:16px;margin-bottom:32px;">
                <div class="stat-card">
                    <p class="stat-label">Total Revenue</p>
                    <p class="stat-value small">NPR ${totalRevenue}</p>
                </div>
                <div class="stat-card">
                    <p class="stat-label">Active Bookings</p>
                    <p class="stat-value">${activeBookings}
                        <span style="font-size:0.8rem;color:var(--clr-muted);font-family:var(--font-main);font-weight:400;">
                            across ${acrossShows} shows
                        </span>
                    </p>
                </div>
            </div>

            <!-- Search + Filters -->
            <form method="get" action="${pageContext.request.contextPath}/adminBookings"
                  style="display:flex;gap:12px;margin-bottom:24px;flex-wrap:wrap;">
                <div style="flex:1;min-width:220px;position:relative;">
                    <svg style="position:absolute;left:12px;top:50%;transform:translateY(-50%);
                                color:var(--clr-muted);"
                         width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                    </svg>
                    <input type="text" name="search" value="${search}"
                           placeholder="Search by Booking ID or Customer Name..."
                           style="width:100%;padding:10px 14px 10px 36px;border:1px solid var(--clr-border);
                                  border-radius:var(--radius);font-family:var(--font-main);font-size:0.88rem;
                                  outline:none;background:var(--clr-white);">
                </div>
                <select name="showId"
                        style="padding:10px 14px;border:1px solid var(--clr-border);border-radius:var(--radius);
                               font-family:var(--font-main);font-size:0.85rem;background:var(--clr-white);
                               color:var(--clr-text);outline:none;min-width:160px;">
                    <option value="">All Shows</option>
                    <c:forEach var="show" items="${shows}">
                        <option value="${show.showId}"
                                ${showFilter == show.showId.toString() ? 'selected' : ''}>
                            ${show.title}
                        </option>
                    </c:forEach>
                </select>
                <select name="status"
                        style="padding:10px 14px;border:1px solid var(--clr-border);border-radius:var(--radius);
                               font-family:var(--font-main);font-size:0.85rem;background:var(--clr-white);
                               color:var(--clr-text);outline:none;min-width:140px;">
                    <option value="">All Statuses</option>
                    <option value="CONFIRMED"  ${statusFilter == 'CONFIRMED'  ? 'selected' : ''}>Confirmed</option>
                    <option value="PENDING"    ${statusFilter == 'PENDING'    ? 'selected' : ''}>Pending</option>
                    <option value="CANCELLED"  ${statusFilter == 'CANCELLED'  ? 'selected' : ''}>Cancelled</option>
                </select>
                <button type="submit" class="btn-add-show" style="padding:10px 20px;">Search</button>
                <a href="${pageContext.request.contextPath}/adminBookings"
                   style="padding:10px 16px;border:1px solid var(--clr-border);border-radius:var(--radius);
                          font-size:0.82rem;font-weight:600;color:var(--clr-muted);display:flex;
                          align-items:center;text-decoration:none;">Clear</a>
            </form>

            <!-- Bookings Table -->
            <div class="current-shows-section" style="padding:0;">
                <table class="shows-admin-table" style="width:100%;">
                    <thead>
                        <tr>
                            <th style="padding:14px 20px;">Booking ID</th>
                            <th style="padding:14px 12px;">Customer</th>
                            <th style="padding:14px 12px;">Show Details</th>
                            <th style="padding:14px 12px;">Seats</th>
                            <th style="padding:14px 12px;">Total</th>
                            <th style="padding:14px 12px;">Status</th>
                            <th style="padding:14px 20px;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty bookings}">
                                <tr>
                                    <td colspan="7" style="text-align:center;padding:48px 0;
                                        color:var(--clr-muted);">
                                        No bookings found.
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="b" items="${bookings}">
                                    <tr>
                                        <td style="padding:16px 20px;">
                                            <span style="font-size:0.78rem;color:var(--clr-muted);">
                                                #BK-${b.bookingId}
                                            </span>
                                            <br>
                                            <span style="font-size:0.75rem;color:var(--clr-muted);">
                                                ${b.bookedAt}
                                            </span>
                                        </td>
                                        <td style="padding:16px 12px;">
                                            <span style="font-weight:700;font-size:0.88rem;">${b.fullName}</span>
                                            <br>
                                            <span style="font-size:0.78rem;color:var(--clr-muted);">${b.email}</span>
                                        </td>
                                        <td style="padding:16px 12px;">
                                            <span style="font-weight:700;font-size:0.88rem;">${b.showTitle}</span>
                                            <br>
                                            <span style="font-size:0.78rem;color:var(--clr-muted);">
                                                ${b.showDate}
                                                <c:if test="${not empty b.showTime}"> &bull; ${b.showTime}</c:if>
                                            </span>
                                        </td>
                                        <td style="padding:16px 12px;font-size:0.82rem;color:var(--clr-muted);">
                                            ${b.seats}
                                        </td>
                                        <td style="padding:16px 12px;font-weight:600;font-size:0.88rem;">
                                            NPR ${b.totalAmount}
                                        </td>
                                        <td style="padding:16px 12px;">
                                            <c:choose>
                                                <c:when test="${b.status == 'CONFIRMED'}">
                                                    <span class="status-pill active">Confirmed</span>
                                                </c:when>
                                                <c:when test="${b.status == 'CANCELLED'}">
                                                    <span class="status-pill draft">Cancelled</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-pill scheduled">Pending</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td style="padding:16px 20px;">
                                            <!-- Update Status Form -->
                                            <form action="${pageContext.request.contextPath}/adminBookings"
                                                  method="post" style="display:inline;">
                                                <input type="hidden" name="bookingId" value="${b.bookingId}">
                                                <select name="status"
                                                        style="padding:4px 8px;border:1px solid var(--clr-border);
                                                               border-radius:var(--radius);font-size:0.75rem;
                                                               font-family:var(--font-main);margin-right:6px;">
                                                    <option value="CONFIRMED" ${b.status=='CONFIRMED'?'selected':''}>Confirmed</option>
                                                    <option value="PENDING"   ${b.status=='PENDING'  ?'selected':''}>Pending</option>
                                                    <option value="CANCELLED" ${b.status=='CANCELLED'?'selected':''}>Cancelled</option>
                                                </select>
                                                <button type="submit" class="table-action-link"
                                                        style="background:none;border:none;cursor:pointer;
                                                               padding:0;font-size:0.75rem;">
                                                    Update
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>
