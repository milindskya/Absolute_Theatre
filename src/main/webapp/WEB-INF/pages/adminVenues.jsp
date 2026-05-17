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
    String venueMsg   = (String) session.getAttribute("venueMsg");
    String venueError = (String) session.getAttribute("venueError");
    if (venueMsg   != null) session.removeAttribute("venueMsg");
    if (venueError != null) session.removeAttribute("venueError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Venues | Absolute Theatre Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
<div class="admin-layout">

    <%@ include file="adminSidebar.jsp" %>

    <div class="admin-main">
        <div class="admin-topbar">
            <span class="admin-topbar-title">Venues</span>
            <div class="admin-topbar-right">
                <span class="admin-date"><%= today %></span>
                <%@ include file="adminTopbarIcons.jsp" %>
            </div>
        </div>

        <div style="padding:32px;">

            <!-- Page Header -->
            <div style="margin-bottom:32px;">
                <h1 style="font-family:var(--font-display);font-size:2rem;font-weight:700;margin-bottom:8px;">
                    Venues
                </h1>
                <p style="color:var(--clr-muted);font-size:0.88rem;">
                    Manage and configure performance spaces and seating arrangements.
                </p>
            </div>

            <!-- Flash messages -->
            <% if (venueMsg != null) { %>
                <div class="form-alert success" style="margin-bottom:24px;"><%= venueMsg %></div>
            <% } %>
            <% if (venueError != null) { %>
                <div class="form-alert error" style="margin-bottom:24px;"><%= venueError %></div>
            <% } %>
            <c:if test="${not empty error}">
                <div class="form-alert error" style="margin-bottom:24px;">${error}</div>
            </c:if>

            <div style="display:grid;grid-template-columns:1fr 380px;gap:40px;align-items:start;">

                <!-- Current Venues List -->
                <div>
                    <h2 style="font-family:var(--font-display);font-size:1.4rem;font-weight:700;
                                margin-bottom:24px;">Current Directory</h2>
                    <c:choose>
                        <c:when test="${empty venues}">
                            <div style="text-align:center;padding:60px 0;color:var(--clr-muted);">
                                <p>No venues added yet. Add one using the form.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div style="display:flex;flex-direction:column;gap:20px;">
                                <c:forEach var="venue" items="${venues}">
                                    <div style="background:var(--clr-white);border:1px solid var(--clr-border);
                                                border-radius:var(--radius);overflow:hidden;">
                                        <!-- Venue image -->
                                        <c:choose>
                                            <c:when test="${not empty venue.imageUrl}">
                                                <img src="${venue.imageUrl}" alt="${venue.name}"
                                                     style="width:100%;height:180px;object-fit:cover;display:block;">
                                            </c:when>
                                            <c:otherwise>
                                                <div style="width:100%;height:180px;background:#2d2d2d;
                                                            display:flex;align-items:center;justify-content:center;
                                                            color:rgba(255,255,255,0.2);font-size:0.75rem;">
                                                    NO IMAGE
                                                </div>
                                            </c:otherwise>
                                        </c:choose>

                                        <div style="padding:20px 24px;">
                                            <div style="display:flex;justify-content:space-between;
                                                        align-items:flex-start;margin-bottom:12px;">
                                                <h3 style="font-family:var(--font-display);font-size:1.3rem;
                                                           font-weight:700;">${venue.name}</h3>
                                                <div style="display:flex;gap:12px;">
                                                    <a href="#editVenue${venue.venueId}"
                                                       onclick="openEditVenue(${venue.venueId},'${venue.name}','${venue.description}',${venue.capacity},'${venue.imageUrl}')"
                                                       class="table-action-link">Edit</a>
                                                    <form action="${pageContext.request.contextPath}/adminVenues"
                                                          method="post" style="display:inline;"
                                                          onsubmit="return confirm('Delete ${venue.name}? This cannot be undone.');">
                                                        <input type="hidden" name="action"   value="delete">
                                                        <input type="hidden" name="venueId"  value="${venue.venueId}">
                                                        <button type="submit"
                                                                style="background:none;border:none;cursor:pointer;
                                                                       font-size:0.78rem;font-weight:700;
                                                                       letter-spacing:0.08em;color:#D32F2F;
                                                                       text-decoration:underline;">
                                                            Delete
                                                        </button>
                                                    </form>
                                                </div>
                                            </div>

                                            <div style="display:grid;grid-template-columns:1fr 1fr;
                                                        gap:16px;margin-bottom:12px;">
                                                <div>
                                                    <p style="font-size:0.65rem;font-weight:700;
                                                               letter-spacing:0.12em;text-transform:uppercase;
                                                               color:var(--clr-muted);margin-bottom:4px;">
                                                        Capacity
                                                    </p>
                                                    <p style="font-size:0.95rem;font-weight:600;">
                                                        ${venue.capacity} Seats
                                                    </p>
                                                </div>
                                            </div>

                                            <c:if test="${not empty venue.description}">
                                                <p style="font-size:0.82rem;color:var(--clr-muted);
                                                           line-height:1.6;">${venue.description}</p>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Add New Venue Form -->
                <div style="position:sticky;top:24px;">
                    <div class="add-show-form">
                        <h2 style="font-family:var(--font-display);font-size:1.3rem;font-weight:700;
                                    margin-bottom:6px;">Add New Space</h2>
                        <p style="font-size:0.82rem;color:var(--clr-muted);margin-bottom:24px;">
                            Register a new performance venue.
                        </p>

                        <form action="${pageContext.request.contextPath}/adminVenues" method="post">
                            <input type="hidden" name="action" value="add">
                            <div class="form-group">
                                <label>Venue Name <span class="req">*</span></label>
                                <input type="text" name="name"
                                       placeholder="e.g. The Grand Hall" required>
                            </div>
                            <div class="form-group">
                                <label>Capacity</label>
                                <input type="number" name="capacity"
                                       placeholder="e.g. 200" min="1">
                            </div>
                            <div class="form-group">
                                <label>Description</label>
                                <textarea name="description" rows="3"
                                          placeholder="Describe the venue..."></textarea>
                            </div>
                            <div class="form-group">
                                <label>Image URL</label>
                                <input type="text" name="imageUrl"
                                       placeholder="https://i.imgur.com/venue.jpg">
                            </div>
                            <div class="add-show-submit-row">
                                <button type="submit" class="btn-add-show">Add Venue +</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Edit Venue Modal -->
<div class="modal-overlay" id="editVenueOverlay">
    <div class="modal-box" style="max-width:480px;">
        <div class="modal-header">
            <div>
                <h2>Edit Venue</h2>
                <p>Update this performance space.</p>
            </div>
            <button class="modal-close" onclick="closeEditVenue()">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/adminVenues" method="post">
            <input type="hidden" name="action"  value="edit">
            <input type="hidden" name="venueId" id="editVenueId">
            <div class="form-group">
                <label>Venue Name <span class="req">*</span></label>
                <input type="text" name="name" id="editVenueName" required>
            </div>
            <div class="form-group">
                <label>Capacity</label>
                <input type="number" name="capacity" id="editVenueCapacity" min="1">
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" id="editVenueDesc" rows="3"></textarea>
            </div>
            <div class="form-group">
                <label>Image URL</label>
                <input type="text" name="imageUrl" id="editVenueImage"
                       placeholder="https://i.imgur.com/venue.jpg">
            </div>
            <div class="add-show-submit-row">
                <button type="button" onclick="closeEditVenue()"
                        style="background:transparent;border:1px solid var(--clr-border);
                               color:var(--clr-muted);padding:14px 24px;margin-right:12px;
                               font-size:0.78rem;font-weight:600;letter-spacing:0.1em;
                               text-transform:uppercase;cursor:pointer;border-radius:var(--radius);">
                    Cancel
                </button>
                <button type="submit" class="btn-add-show">Save Changes</button>
            </div>
        </form>
    </div>
</div>

<script>
    function openEditVenue(id, name, desc, capacity, imageUrl) {
        document.getElementById('editVenueId').value       = id;
        document.getElementById('editVenueName').value     = name;
        document.getElementById('editVenueDesc').value     = desc;
        document.getElementById('editVenueCapacity').value = capacity;
        document.getElementById('editVenueImage').value    = imageUrl;
        document.getElementById('editVenueOverlay').classList.add('active');
        document.body.style.overflow = 'hidden';
    }

    function closeEditVenue() {
        document.getElementById('editVenueOverlay').classList.remove('active');
        document.body.style.overflow = '';
    }

    document.getElementById('editVenueOverlay').addEventListener('click', function(e) {
        if (e.target === this) closeEditVenue();
    });
</script>

</body>
</html>
