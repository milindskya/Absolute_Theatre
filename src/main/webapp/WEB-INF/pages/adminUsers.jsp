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
    String userMsg   = (String) session.getAttribute("userMsg");
    String userError = (String) session.getAttribute("userError");
    if (userMsg   != null) session.removeAttribute("userMsg");
    if (userError != null) session.removeAttribute("userError");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Users | Absolute Theatre Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body>
<div class="admin-layout">

    <%@ include file="adminSidebar.jsp" %>

    <div class="admin-main">
        <div class="admin-topbar">
            <span class="admin-topbar-title">Users</span>
            <div class="admin-topbar-right">
                <span class="admin-date"><%= today %></span>
                <%@ include file="adminTopbarIcons.jsp" %>
            </div>
        </div>

        <div style="padding:32px;">

            <!-- Page Header -->
            <div style="display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:32px;">
                <div>
                    <p style="font-size:0.72rem;font-weight:600;letter-spacing:0.12em;
                               text-transform:uppercase;color:var(--clr-muted);margin-bottom:4px;">
                        Administration
                    </p>
                    <h1 style="font-family:var(--font-display);font-size:2.4rem;font-weight:900;">
                        User Management
                    </h1>
                </div>
            </div>

            <!-- Flash messages -->
            <% if (userMsg != null) { %>
                <div class="form-alert success" style="margin-bottom:24px;"><%= userMsg %></div>
            <% } %>
            <% if (userError != null) { %>
                <div class="form-alert error" style="margin-bottom:24px;"><%= userError %></div>
            <% } %>
            <c:if test="${not empty error}">
                <div class="form-alert error" style="margin-bottom:24px;">${error}</div>
            </c:if>

            <!-- Stat Cards -->
            <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:16px;margin-bottom:32px;">
                <div class="stat-card">
                    <p class="stat-label">Total Members</p>
                    <p class="stat-value">${totalMembers}</p>
                </div>
                <div class="stat-card">
                    <p class="stat-label">New This Month</p>
                    <p class="stat-value">${newThisMonth}</p>
                </div>
            </div>

            <!-- Search + Role Filter -->
            <form method="get" action="${pageContext.request.contextPath}/adminUsers"
                  style="display:flex;gap:12px;align-items:center;margin-bottom:24px;flex-wrap:wrap;">
                <div style="flex:1;min-width:220px;position:relative;">
                    <svg style="position:absolute;left:12px;top:50%;transform:translateY(-50%);
                                color:var(--clr-muted);"
                         width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
                    </svg>
                    <input type="text" name="search" value="${search}"
                           placeholder="Search by name or email..."
                           style="width:100%;padding:10px 14px 10px 36px;border:1px solid var(--clr-border);
                                  border-radius:var(--radius);font-family:var(--font-main);font-size:0.88rem;
                                  outline:none;background:var(--clr-white);">
                </div>
                <div style="display:flex;align-items:center;gap:8px;">
                    <span style="font-size:0.75rem;font-weight:700;letter-spacing:0.1em;
                                 text-transform:uppercase;color:var(--clr-muted);">
                        Filter Role:
                    </span>
                    <c:forEach var="r" items="${['ALL','ADMIN','CUSTOMER']}">
                        <button type="submit" name="role" value="${r}"
                                style="padding:8px 18px;border-radius:20px;font-size:0.8rem;font-weight:600;
                                       cursor:pointer;transition:all 0.2s;
                                       background:${roleFilter == r || (empty roleFilter && r == 'ALL') ? 'var(--clr-primary)' : 'transparent'};
                                       color:${roleFilter == r || (empty roleFilter && r == 'ALL') ? 'var(--clr-white)' : 'var(--clr-muted)'};
                                       border:1px solid ${roleFilter == r || (empty roleFilter && r == 'ALL') ? 'var(--clr-primary)' : 'var(--clr-border)'};">
                            ${r == 'ALL' ? 'All' : r == 'ADMIN' ? 'Admin' : 'Customer'}
                        </button>
                    </c:forEach>
                </div>
            </form>

            <!-- Users Table -->
            <div class="current-shows-section" style="padding:0;">
                <table class="shows-admin-table" style="width:100%;">
                    <thead>
                        <tr>
                            <th style="padding:14px 20px;">User</th>
                            <th style="padding:14px 12px;">Role</th>
                            <th style="padding:14px 12px;">Phone</th>
                            <th style="padding:14px 12px;">Joined Date</th>
                            <th style="padding:14px 12px;">Status</th>
                            <th style="padding:14px 20px;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty users}">
                                <tr>
                                    <td colspan="6" style="text-align:center;padding:48px 0;
                                        color:var(--clr-muted);">No users found.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="u" items="${users}">
                                    <tr>
                                        <td style="padding:16px 20px;">
                                            <!-- Avatar initials -->
                                            <div style="display:flex;align-items:center;gap:12px;">
                                                <div style="width:38px;height:38px;border-radius:50%;
                                                            background:var(--clr-border);display:flex;
                                                            align-items:center;justify-content:center;
                                                            font-size:0.75rem;font-weight:700;
                                                            color:var(--clr-muted);flex-shrink:0;">
                                                    ${u.fullName.substring(0,1).toUpperCase()}${u.fullName.contains(' ') ? u.fullName.substring(u.fullName.indexOf(' ')+1,u.fullName.indexOf(' ')+2).toUpperCase() : ''}
                                                </div>
                                                <div>
                                                    <p style="font-weight:700;font-size:0.88rem;">${u.fullName}</p>
                                                    <p style="font-size:0.78rem;color:var(--clr-muted);">${u.email}</p>
                                                </div>
                                            </div>
                                        </td>
                                        <td style="padding:16px 12px;">
                                            <c:choose>
                                                <c:when test="${u.role == 'ADMIN'}">
                                                    <span class="status-pill active" style="font-size:0.68rem;">Admin</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-pill scheduled" style="font-size:0.68rem;">Customer</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td style="padding:16px 12px;font-size:0.82rem;color:var(--clr-muted);">
                                            ${u.phone}
                                        </td>
                                        <td style="padding:16px 12px;font-size:0.82rem;color:var(--clr-muted);">
                                            ${u.createdAt}
                                        </td>
                                        <td style="padding:16px 12px;">
                                            <c:choose>
                                                <c:when test="${u.isLocked}">
                                                    <span style="display:flex;align-items:center;gap:6px;
                                                                 font-size:0.8rem;color:#D32F2F;font-weight:600;">
                                                        <span style="width:8px;height:8px;border-radius:50%;
                                                                     background:#D32F2F;display:inline-block;"></span>
                                                        Locked
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span style="display:flex;align-items:center;gap:6px;
                                                                 font-size:0.8rem;color:#388E3C;font-weight:600;">
                                                        <span style="width:8px;height:8px;border-radius:50%;
                                                                     background:#388E3C;display:inline-block;"></span>
                                                        Active
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td style="padding:16px 20px;">
                                            <c:if test="${u.role != 'ADMIN'}">
                                                <form action="${pageContext.request.contextPath}/adminUsers"
                                                      method="post" style="display:inline;">
                                                    <input type="hidden" name="userId" value="${u.userId}">
                                                    <c:choose>
                                                        <c:when test="${u.isLocked}">
                                                            <input type="hidden" name="action" value="unlock">
                                                            <button type="submit" class="table-action-link"
                                                                    style="background:none;border:none;cursor:pointer;
                                                                           color:#388E3C;">
                                                                Unlock
                                                            </button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <input type="hidden" name="action" value="lock">
                                                            <button type="submit" class="table-action-link"
                                                                    style="background:none;border:none;cursor:pointer;
                                                                           color:#D32F2F;">
                                                                Lock
                                                            </button>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </form>
                                            </c:if>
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
