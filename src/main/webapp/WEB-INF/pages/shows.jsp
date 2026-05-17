<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.absolutetheatre.model.User" %>
<%
    User currentUser = (User)(session != null ? session.getAttribute("loggedUser") : null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>What's On | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/shows.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
</head>
<body class="shows-page">

<div class="shows-topbar">
    <div class="shows-topbar-left">
        <a href="${pageContext.request.contextPath}/" class="shows-topbar-logo">Absolute Theatre</a>
        <ul class="shows-topbar-nav">
            <li><a href="${pageContext.request.contextPath}/shows" class="active">What's On</a></li>
            <li><a href="${pageContext.request.contextPath}/about">Visit</a></li>
        </ul>
    </div>
    <div class="shows-topbar-right">
        <form action="${pageContext.request.contextPath}/shows" method="get"
		      style="display:flex;align-items:center;">
		    <div class="shows-search-bar">
		        <svg width="14" height="14" fill="none" stroke="currentColor"
		             stroke-width="2" viewBox="0 0 24 24">
		            <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
		        </svg>
		        <input type="text" name="search" placeholder="Search shows..."
		               value="${searchQuery}" autocomplete="off">
		    </div>
		</form>
        <% if (currentUser != null) { %>
            <a href="${pageContext.request.contextPath}/dashboard" class="shows-topbar-icon" title="My Account">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
            </a>
        <% } else { %>
            <button class="shows-topbar-icon" id="openAuthBtn" title="Account">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
            </button>
        <% } %>
        <button class="shows-topbar-icon" aria-label="Cart">
            <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                <path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/>
                <line x1="3" y1="6" x2="21" y2="6"/>
                <path d="M16 10a4 4 0 0 1-8 0"/>
            </svg>
        </button>
    </div>
</div>

<div class="overlay" id="overlay"></div>
<div class="auth-panel" id="authPanel">
    <div class="auth-panel-header">
        <span class="auth-panel-brand">Absolute Theatre</span>
        <button class="auth-close-btn" id="closeAuthBtn">&times;</button>
    </div>
    <div class="auth-tabs">
        <button class="auth-tab active" data-tab="account">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                <circle cx="12" cy="7" r="4"/>
            </svg>Account
        </button>
        <button class="auth-tab" data-tab="signin">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                <polyline points="10 17 15 12 10 7"/>
                <line x1="15" y1="12" x2="3" y2="12"/>
            </svg>Sign In
        </button>
        <button class="auth-tab" data-tab="register">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                <circle cx="9" cy="7" r="4"/>
                <line x1="19" y1="8" x2="19" y2="14"/>
                <line x1="22" y1="11" x2="16" y2="11"/>
            </svg>Register
        </button>
    </div>
    <div class="auth-pane active" id="pane-account">
        <h2 class="auth-panel-title">Your Account</h2>
        <p class="auth-panel-subtitle">Book your next extraordinary experience with us.</p>
        <div class="auth-account-actions">
            <button class="btn btn-primary btn-full" onclick="switchTab('signin')">Sign in</button>
        </div>
        <div class="auth-new-account">
            New to the House?
            <a href="#" onclick="switchTab('register'); return false;">Create an account</a>
        </div>
    </div>
    <div class="auth-pane" id="pane-signin">
        <h2 class="auth-panel-title">Welcome Back</h2>
        <p class="auth-panel-subtitle">Sign in to book shows.</p>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="email@example.com" required>
            </div>
            <div class="form-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>
            <button type="submit" class="btn btn-primary btn-full">Sign In &rarr;</button>
        </form>
        <div class="auth-new-account">
            New to the House?
            <a href="#" onclick="switchTab('register'); return false;">Create an account</a>
        </div>
    </div>
    <div class="auth-pane" id="pane-register">
        <h2 class="auth-panel-title">It's nice<br>to meet you</h2>
        <p class="auth-panel-subtitle">Enter your details to create an account.</p>
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>First Name <span style="color:var(--clr-error)">*</span></label>
                    <input type="text" name="firstName" placeholder="e.g. Sebastian" required>
                </div>
                <div class="form-group">
                    <label>Last Name <span style="color:var(--clr-error)">*</span></label>
                    <input type="text" name="lastName" placeholder="e.g. Sterling" required>
                </div>
            </div>
            <div class="form-group">
                <label>Email Address <span style="color:var(--clr-error)">*</span></label>
                <input type="email" name="email" placeholder="name@domain.com" required>
            </div>
            <div class="form-group">
                <label>Phone Number <span style="color:var(--clr-error)">*</span></label>
                <input type="tel" name="phone" placeholder="+977 98XXXXXXXX" required>
            </div>
            <div class="form-group">
                <label>Password <span style="color:var(--clr-error)">*</span></label>
                <input type="password" name="password" required>
            </div>
            <div class="form-group">
                <label>Confirm Password <span style="color:var(--clr-error)">*</span></label>
                <input type="password" name="confirmPassword" required>
            </div>
            <button type="submit" class="btn btn-primary btn-full">Create Account</button>
            <div class="auth-divider">or</div>
            <p style="text-align:center;font-size:0.85rem;">
                Already have an account?
                <a href="#" onclick="switchTab('signin');return false;"
                   style="font-weight:600;text-decoration:underline;">Sign In</a>
            </p>
        </form>
    </div>
</div>

<div class="breadcrumb">
    <a href="${pageContext.request.contextPath}/">Home</a>
    <span class="sep">›</span>
    <span>What's On</span>
</div>

<div class="shows-page-title">
    <h1>What's On</h1>
    <c:if test="${not empty searchQuery}">
        <p style="font-size:0.9rem;color:var(--clr-muted);margin-top:8px;">
            Showing results for <strong style="color:var(--clr-primary);">"${searchQuery}"</strong>
            — ${shows.size()} show(s) found &nbsp;
            <a href="${pageContext.request.contextPath}/shows"
               style="font-size:0.82rem;color:var(--clr-muted);text-decoration:underline;">
                Clear search
            </a>
        </p>
    </c:if>
</div>

<form method="get" action="${pageContext.request.contextPath}/shows" id="filterForm">
<input type="hidden" name="search" value="${searchQuery}">
    <div class="filter-bar">
        <span class="filter-label">Filter:</span>
        <div class="filter-select-wrap">
            <select name="genre" onchange="document.getElementById('filterForm').submit()">
                <option value="">Category</option>
                <c:forEach var="g" items="${genres}">
                    <option value="${g}" ${selectedGenre == g ? 'selected' : ''}>${g}</option>
                </c:forEach>
            </select>
        </div>
        <div class="filter-divider"></div>
        <div class="filter-date-group">
            <span class="date-label">From:</span>
            <input type="date" name="from" value="${fromDate}"
                   onchange="document.getElementById('filterForm').submit()">
        </div>
        <div class="filter-divider"></div>
        <div class="filter-date-group">
            <span class="date-label">To:</span>
            <input type="date" name="to" value="${toDate}"
                   onchange="document.getElementById('filterForm').submit()">
        </div>
        <button type="button" class="filter-clear"
                onclick="window.location='${pageContext.request.contextPath}/shows'">
            Clear All
        </button>
    </div>
</form>

<c:if test="${not empty error}">
    <div class="shows-error">${error}</div>
</c:if>

<div class="shows-page-grid">
    <c:choose>
        <c:when test="${empty shows}">
            <div class="shows-empty">
                <h3>No shows found</h3>
                <p>Try adjusting your filters or check back soon for upcoming performances.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="show" items="${shows}">
                <div class="show-listing-card"
                     onclick="window.location='${pageContext.request.contextPath}/show?id=${show.showId}'">
                    <c:choose>
                        <c:when test="${not empty show.thumbnailUrl}">
                            <img class="show-listing-img" src="${show.thumbnailUrl}" alt="${show.title}">
                        </c:when>
                        <c:when test="${not empty show.imageUrl}">
                            <img class="show-listing-img" src="${show.imageUrl}" alt="${show.title}">
                        </c:when>
                        <c:otherwise>
                            <div class="show-listing-img-placeholder">NO IMAGE</div>
                        </c:otherwise>
                    </c:choose>
                    <p class="show-listing-genre">${show.genre}</p>
                    <h3 class="show-listing-title">${show.title}</h3>
                    <p class="show-listing-date">${show.showDate}</p>
                    <p class="show-listing-venue">${show.venueName}</p>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<c:if test="${not empty shows}">
    <div class="load-more-wrap">
        <button class="btn-load-more">Load More Performances</button>
    </div>
</c:if>

<footer class="site-footer">
    <div class="container footer-inner">
        <div class="footer-logo">Absolute Theatre</div>
        <ul class="footer-links">
            <li><a href="${pageContext.request.contextPath}/about">About</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">Contact</a></li>
            <li><a href="#">Privacy</a></li>
        </ul>
        <p class="footer-copy">&copy; 2026 Absolute Theatre. All rights reserved.</p>
    </div>
</footer>

<script>
    const authPanel = document.getElementById('authPanel');
    const overlay   = document.getElementById('overlay');
    const openBtn   = document.getElementById('openAuthBtn');
    const closeBtn  = document.getElementById('closeAuthBtn');

    if (openBtn) {
        openBtn.addEventListener('click', function() {
            authPanel.classList.add('open');
            overlay.classList.add('active');
            document.body.style.overflow = 'hidden';
        });
    }
    closeBtn.addEventListener('click', closePanel);
    overlay.addEventListener('click', closePanel);

    function closePanel() {
        authPanel.classList.remove('open');
        overlay.classList.remove('active');
        document.body.style.overflow = '';
    }

    function switchTab(tabName) {
        document.querySelectorAll('.auth-tab').forEach(t => t.classList.remove('active'));
        document.querySelectorAll('.auth-pane').forEach(p => p.classList.remove('active'));
        document.querySelector('[data-tab="' + tabName + '"]').classList.add('active');
        document.getElementById('pane-' + tabName).classList.add('active');
        if (!authPanel.classList.contains('open')) {
            authPanel.classList.add('open');
            overlay.classList.add('active');
            document.body.style.overflow = 'hidden';
        }
    }

    document.querySelectorAll('.auth-tab').forEach(function(tab) {
        tab.addEventListener('click', function() { switchTab(this.dataset.tab); });
    });
</script>

</body>
</html>
