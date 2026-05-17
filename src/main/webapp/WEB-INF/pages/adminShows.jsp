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
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Shows | Absolute Theatre Admin</title>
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
                <a href="${pageContext.request.contextPath}/adminDashboard">
                    <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
                        <rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/>
                    </svg>
                    Dashboard
                </a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/adminShows" class="active">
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
            <p class="admin-name"><%= adminUser.getFullName() %></p>
            <a href="${pageContext.request.contextPath}/logout">Sign Out</a>
        </div>
    </aside>

    <!-- ====== MAIN ====== -->
    <div class="admin-main">

        <!-- Top Bar -->
        <div class="admin-topbar">
            <span class="admin-topbar-title">Shows</span>
            <div class="admin-topbar-right">
                <span class="admin-date"><%= today %></span>
                <div class="admin-topbar-icons">
                    <button class="admin-icon-btn">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <rect x="3" y="4" width="18" height="18" rx="2"/>
                            <line x1="16" y1="2" x2="16" y2="6"/>
                            <line x1="8" y1="2" x2="8" y2="6"/>
                            <line x1="3" y1="10" x2="21" y2="10"/>
                        </svg>
                    </button>
                    <button class="admin-icon-btn">
                        <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
                            <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
                        </svg>
                    </button>
                    <button class="admin-icon-btn">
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

        <!-- Shows Body -->
        <div class="admin-shows-layout">

            <!-- Add Show Section -->
            <div class="add-show-section">
                <div class="add-show-intro">
                    <h2>Add New Show</h2>
                    <p>Define the creative essence and logistical parameters for a new theatrical production.</p>
                </div>

                <div class="add-show-form">
                    <c:if test="${not empty formSuccess}">
                        <div class="form-alert success">${formSuccess}</div>
                    </c:if>
                    <c:if test="${not empty formError}">
                        <div class="form-alert error">${formError}</div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/adminShows" method="post">
                        <div class="form-group">
                            <label>Title <span class="req">*</span></label>
                            <input type="text" name="title" placeholder="The Grand Soliloquy" required>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label>Genre <span class="req">*</span></label>
                                <input type="text" name="genre" placeholder="Contemporary Tragedy" required>
                            </div>
                            <div class="form-group">
                                <label>Venue <span class="req">*</span></label>
                                <select name="venueId" required>
                                    <option value="">Select Venue</option>
                                    <c:forEach var="venue" items="${venues}">
                                        <option value="${venue.venueId}">${venue.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Description <span class="req">*</span></label>
                            <textarea name="description"
                                      placeholder="A visceral exploration of human ambition..."></textarea>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label>Show Date <span class="req">*</span></label>
                                <input type="date" name="showDate" required>
                            </div>
                            <div class="form-group">
                                <label>Show Time <span class="req">*</span></label>
                                <input type="time" name="showTime" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label>Duration (min)</label>
                                <input type="number" name="duration" placeholder="120" min="1">
                            </div>
                            <div class="form-group">
                                <label>Price (NPR) <span class="req">*</span></label>
                                <input type="number" name="price" placeholder="85.00"
                                       step="0.01" min="0" required>
                            </div>
                        </div>

                        <%-- ====== TWO IMAGE FIELDS ====== --%>
                        <div class="form-group">
                            <label>Background Image URL
                                <span style="font-weight:400;font-size:0.72rem;color:var(--clr-muted);
                                             text-transform:none;letter-spacing:0;">
                                    — used on the show detail page hero
                                </span>
                            </label>
                            <input type="text" name="imageUrl"
                                   placeholder="https://i.imgur.com/background.jpg">
                        </div>
                        <div class="form-group">
                            <label>Thumbnail URL
                                <span style="font-weight:400;font-size:0.72rem;color:var(--clr-muted);
                                             text-transform:none;letter-spacing:0;">
                                    — used on cards, grids &amp; listings
                                </span>
                            </label>
                            <input type="text" name="thumbnailUrl"
                                   placeholder="https://i.imgur.com/thumbnail.jpg">
                        </div>

                        <div class="form-group">
                            <label>Status <span class="req">*</span></label>
                            <select name="status" required>
                                <option value="DRAFT">Draft</option>
                                <option value="ACTIVE">Active</option>
                                <option value="CANCELLED">Cancelled</option>
                            </select>
                        </div>

                        <div class="add-show-submit-row">
                            <button type="submit" class="btn-add-show">Add Performance</button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Current Shows Table -->
            <div class="current-shows-section">
                <div class="current-shows-header">
                    <h2>Current Shows</h2>
                    <span class="filter-tag">
                        <svg width="14" height="14" fill="none" stroke="currentColor"
                             stroke-width="2" viewBox="0 0 24 24">
                            <polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3"/>
                        </svg>
                        Filter: All Productions
                    </span>
                </div>

                <table class="shows-admin-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>Genre</th>
                            <th>Date</th>
                            <th>Price</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty shows}">
                                <tr>
                                    <td colspan="7" style="text-align:center;
                                        color:var(--clr-muted);padding:40px 0;">
                                        No shows yet. Add one above!
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="show" items="${shows}">
                                    <tr>
                                        <td class="show-id">#${show.showId}</td>
                                        <td class="show-title-cell">${show.title}</td>
                                        <td class="show-genre-cell">${show.genre}</td>
                                        <td style="font-size:0.85rem;">${show.showDate}</td>
                                        <td style="font-size:0.85rem;">NPR ${show.price}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${show.status == 'ACTIVE'}">
                                                    <span class="status-pill active">Live</span>
                                                </c:when>
                                                <c:when test="${show.status == 'DRAFT'}">
                                                    <span class="status-pill draft">Draft</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-pill scheduled">${show.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/show?id=${show.showId}"
                                               class="table-action-link">View</a>
                                            <a href="#"
                                               class="table-action-link edit-btn"
                                               data-id="${show.showId}"
                                               data-title="${show.title}"
                                               data-genre="${show.genre}"
                                               data-venueid="${show.venueId}"
                                               data-description="${show.description}"
                                               data-showdate="${show.showDate}"
                                               data-showtime="${show.showTime}"
                                               data-duration="${show.durationMin}"
                                               data-price="${show.price}"
                                               data-imageurl="${show.imageUrl}"
                                               data-thumbnailurl="${show.thumbnailUrl}"
                                               data-status="${show.status}">Edit</a>
                                            <a href="#"
                                               class="table-action-link delete-btn"
                                               style="color:#D32F2F;"
                                               data-id="${show.showId}"
                                               data-title="${show.title}">Delete</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

        </div><!-- end admin-shows-layout -->
    </div><!-- end admin-main -->
</div><!-- end admin-layout -->

<!-- ====== EDIT SHOW MODAL ====== -->
<div class="modal-overlay" id="editModalOverlay">
    <div class="modal-box">
        <div class="modal-header">
            <div>
                <h2>Edit Show</h2>
                <p>Update the details for this production.</p>
            </div>
            <button class="modal-close" onclick="closeEditModal()">&times;</button>
        </div>

        <%
            String editSuccess = (String) session.getAttribute("editSuccess");
            String editError   = (String) session.getAttribute("editError");
            if (editSuccess != null) { session.removeAttribute("editSuccess"); %>
            <div class="form-alert success"><%= editSuccess %></div>
        <% } if (editError != null) { session.removeAttribute("editError"); %>
            <div class="form-alert error"><%= editError %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/adminShows/edit" method="post">
            <input type="hidden" name="showId" id="editShowId">

            <div class="form-group">
                <label>Title <span class="req">*</span></label>
                <input type="text" name="title" id="editTitle" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Genre <span class="req">*</span></label>
                    <input type="text" name="genre" id="editGenre" required>
                </div>
                <div class="form-group">
                    <label>Venue <span class="req">*</span></label>
                    <select name="venueId" id="editVenueId" required>
                        <option value="">Select Venue</option>
                        <c:forEach var="venue" items="${venues}">
                            <option value="${venue.venueId}">${venue.name}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description" id="editDescription"></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Show Date <span class="req">*</span></label>
                    <input type="date" name="showDate" id="editShowDate" required>
                </div>
                <div class="form-group">
                    <label>Show Time <span class="req">*</span></label>
                    <input type="time" name="showTime" id="editShowTime" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Duration (min)</label>
                    <input type="number" name="duration" id="editDuration" min="1">
                </div>
                <div class="form-group">
                    <label>Price (NPR) <span class="req">*</span></label>
                    <input type="number" name="price" id="editPrice"
                           step="0.01" min="0" required>
                </div>
            </div>

            <%-- ====== TWO IMAGE FIELDS IN EDIT MODAL ====== --%>
            <div class="form-group">
                <label>Background Image URL
                    <span style="font-weight:400;font-size:0.72rem;color:var(--clr-muted);
                                 text-transform:none;letter-spacing:0;">
                        — show detail page hero
                    </span>
                </label>
                <input type="text" name="imageUrl" id="editImageUrl"
                       placeholder="https://i.imgur.com/background.jpg">
            </div>
            <div class="form-group">
                <label>Thumbnail URL
                    <span style="font-weight:400;font-size:0.72rem;color:var(--clr-muted);
                                 text-transform:none;letter-spacing:0;">
                        — cards, grids &amp; listings
                    </span>
                </label>
                <input type="text" name="thumbnailUrl" id="editThumbnailUrl"
                       placeholder="https://i.imgur.com/thumbnail.jpg">
            </div>

            <div class="form-group">
                <label>Status <span class="req">*</span></label>
                <select name="status" id="editStatus" required>
                    <option value="DRAFT">Draft</option>
                    <option value="ACTIVE">Active</option>
                    <option value="CANCELLED">Cancelled</option>
                </select>
            </div>

            <div class="add-show-submit-row">
                <button type="button" onclick="closeEditModal()"
                    style="background:transparent;border:1px solid var(--clr-border);
                           color:var(--clr-muted);padding:14px 24px;margin-right:12px;
                           font-size:0.78rem;font-weight:600;letter-spacing:0.1em;
                           text-transform:uppercase;cursor:pointer;
                           border-radius:var(--radius);">
                    Cancel
                </button>
                <button type="submit" class="btn-add-show">Save Changes</button>
            </div>
        </form>
    </div>
</div>

<!-- ====== DELETE CONFIRM MODAL ====== -->
<div class="modal-overlay" id="deleteModalOverlay">
    <div class="modal-box" style="max-width:420px;">
        <div class="modal-header">
            <div>
                <h2>Delete Show</h2>
                <p>This action cannot be undone.</p>
            </div>
            <button class="modal-close" onclick="closeDeleteModal()">&times;</button>
        </div>
        <p style="font-size:0.92rem;color:var(--clr-muted);margin-bottom:28px;">
            Are you sure you want to delete
            <strong id="deleteShowName" style="color:var(--clr-primary);"></strong>?
        </p>
        <form action="${pageContext.request.contextPath}/adminShows/delete" method="post">
            <input type="hidden" name="showId" id="deleteShowId">
            <div style="display:flex;justify-content:flex-end;gap:12px;">
                <button type="button" onclick="closeDeleteModal()"
                    style="background:transparent;border:1px solid var(--clr-border);
                           color:var(--clr-muted);padding:12px 24px;
                           font-size:0.78rem;font-weight:600;letter-spacing:0.1em;
                           text-transform:uppercase;cursor:pointer;
                           border-radius:var(--radius);">
                    Cancel
                </button>
                <button type="submit"
                    style="background:#D32F2F;color:#fff;border:none;
                           padding:12px 24px;font-size:0.78rem;font-weight:700;
                           letter-spacing:0.1em;text-transform:uppercase;
                           cursor:pointer;border-radius:var(--radius);">
                    Delete
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    document.querySelectorAll('.edit-btn').forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            var d = this.dataset;

            document.getElementById('editShowId').value        = d.id;
            document.getElementById('editTitle').value         = d.title;
            document.getElementById('editGenre').value         = d.genre;
            document.getElementById('editDescription').value   = d.description || '';
            document.getElementById('editShowDate').value      = d.showdate;
            document.getElementById('editShowTime').value      = d.showtime ? d.showtime.substring(0, 5) : '';
            document.getElementById('editDuration').value      = d.duration || '';
            document.getElementById('editPrice').value         = d.price;
            document.getElementById('editImageUrl').value      = d.imageurl || '';
            document.getElementById('editThumbnailUrl').value  = d.thumbnailurl || '';

            var venueSelect = document.getElementById('editVenueId');
            for (var i = 0; i < venueSelect.options.length; i++) {
                venueSelect.options[i].selected = (venueSelect.options[i].value === d.venueid);
            }

            var statusSelect = document.getElementById('editStatus');
            for (var j = 0; j < statusSelect.options.length; j++) {
                statusSelect.options[j].selected = (statusSelect.options[j].value === d.status);
            }

            document.getElementById('editModalOverlay').classList.add('active');
            document.body.style.overflow = 'hidden';
        });
    });

    function closeEditModal() {
        document.getElementById('editModalOverlay').classList.remove('active');
        document.body.style.overflow = '';
    }

    document.getElementById('editModalOverlay').addEventListener('click', function(e) {
        if (e.target === this) closeEditModal();
    });

    document.querySelectorAll('.delete-btn').forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            document.getElementById('deleteShowId').value = this.dataset.id;
            document.getElementById('deleteShowName').textContent = this.dataset.title;
            document.getElementById('deleteModalOverlay').classList.add('active');
            document.body.style.overflow = 'hidden';
        });
    });

    function closeDeleteModal() {
        document.getElementById('deleteModalOverlay').classList.remove('active');
        document.body.style.overflow = '';
    }

    document.getElementById('deleteModalOverlay').addEventListener('click', function(e) {
        if (e.target === this) closeDeleteModal();
    });
</script>

</body>
</html>
