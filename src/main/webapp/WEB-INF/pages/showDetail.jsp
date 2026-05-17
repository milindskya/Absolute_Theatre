<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.absolutetheatre.model.User" %>
<%
    User detailUser = (User)(session != null ? session.getAttribute("loggedUser") : null);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${show.title} | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/showDetail.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
</head>
<body class="show-detail-page">

<%@ include file="header.jsp" %>

<!-- ====== HERO — uses imageUrl (background/full image) ====== -->
<section class="show-hero">
    <c:choose>
        <c:when test="${not empty show.imageUrl}">
            <img class="show-hero-img" src="${show.imageUrl}" alt="${show.title}">
        </c:when>
        <c:otherwise>
            <div class="show-hero-placeholder"></div>
        </c:otherwise>
    </c:choose>
    <div class="show-hero-overlay"></div>
    <div class="show-hero-content">
        <span class="show-hero-genre">${show.genre}</span>
        <h1 class="show-hero-title">${show.title}</h1>
    </div>
</section>

<!-- ====== PRICE BAR ====== -->
<div class="show-price-bar">
    <div>
        <p class="price-label">Pricing</p>
        <p class="price-value">From NPR ${show.price}</p>
    </div>

    <% if (detailUser != null) { %>
        <a href="${pageContext.request.contextPath}/booking?showId=${show.showId}"
           class="btn-book-now">
            <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                <rect x="3" y="4" width="18" height="18" rx="2"/>
                <line x1="16" y1="2" x2="16" y2="6"/>
                <line x1="8" y1="2" x2="8" y2="6"/>
                <line x1="3" y1="10" x2="21" y2="10"/>
            </svg>
            Book Now
        </a>
    <% } else { %>
        <button class="btn-book-now" onclick="openAuthForBooking()">
            <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                <rect x="3" y="4" width="18" height="18" rx="2"/>
                <line x1="16" y1="2" x2="16" y2="6"/>
                <line x1="8" y1="2" x2="8" y2="6"/>
                <line x1="3" y1="10" x2="21" y2="10"/>
            </svg>
            Book Now
        </button>
    <% } %>
</div>

<!-- ====== MAIN CONTENT ====== -->
<div class="show-content">

    <!-- Description (left column) -->
    <div class="show-description-col">
        <p class="show-tagline">
            <c:choose>
                <c:when test="${not empty show.description}">
                    ${show.description}
                </c:when>
                <c:otherwise>
                    An unforgettable theatrical experience awaits.
                </c:otherwise>
            </c:choose>
        </p>
    </div>

    <!-- Details Sidebar (right column — sticky) -->
    <aside class="show-details-sidebar">

        <% if (detailUser != null) { %>
            <a href="${pageContext.request.contextPath}/booking?showId=${show.showId}"
               class="btn-book-now"
               style="width:100%;justify-content:center;margin-bottom:24px;display:flex;">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <rect x="3" y="4" width="18" height="18" rx="2"/>
                    <line x1="16" y1="2" x2="16" y2="6"/>
                    <line x1="8" y1="2" x2="8" y2="6"/>
                    <line x1="3" y1="10" x2="21" y2="10"/>
                </svg>
                Book Now
            </a>
        <% } else { %>
            <button class="btn-book-now" onclick="openAuthForBooking()"
                    style="width:100%;justify-content:center;margin-bottom:24px;display:flex;">
                <svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <rect x="3" y="4" width="18" height="18" rx="2"/>
                    <line x1="16" y1="2" x2="16" y2="6"/>
                    <line x1="8" y1="2" x2="8" y2="6"/>
                    <line x1="3" y1="10" x2="21" y2="10"/>
                </svg>
                Book Now
            </button>
        <% } %>

        <div class="show-detail-row">
            <span class="detail-key">Dates</span>
            <span class="detail-val">${show.showDate}</span>
        </div>

        <div class="show-detail-row">
            <span class="detail-key">Venue</span>
            <span class="detail-val">${show.venueName}</span>
        </div>

        <c:if test="${show.durationMin > 0}">
            <div class="show-detail-row">
                <span class="detail-key">Duration</span>
                <span class="detail-val">${show.durationMin} mins</span>
            </div>
        </c:if>

        <div class="show-detail-row">
            <span class="detail-key">Pricing</span>
            <span class="detail-val">From NPR ${show.price}</span>
        </div>

        <div class="show-detail-row">
            <span class="detail-key">Status</span>
            <span class="detail-val">${show.status}</span>
        </div>

    </aside>

</div>

<!-- ====== YOU MAY ALSO LIKE — uses thumbnail with fallback ====== -->
<c:if test="${not empty relatedShows}">
    <section class="related-section">
        <div style="max-width:1200px;margin:0 auto;">
            <span class="related-label">You May Also Like</span>
            <div class="related-grid">
                <c:forEach var="related" items="${relatedShows}">
                    <div class="related-card"
                         onclick="window.location='${pageContext.request.contextPath}/show?id=${related.showId}'">
                        <c:choose>
                            <c:when test="${not empty related.thumbnailUrl}">
                                <img class="related-card-img"
                                     src="${related.thumbnailUrl}"
                                     alt="${related.title}">
                            </c:when>
                            <c:when test="${not empty related.imageUrl}">
                                <img class="related-card-img"
                                     src="${related.imageUrl}"
                                     alt="${related.title}">
                            </c:when>
                            <c:otherwise>
                                <div class="related-card-img-placeholder">NO IMAGE</div>
                            </c:otherwise>
                        </c:choose>
                        <p class="related-card-genre">${related.genre}</p>
                        <h3 class="related-card-title">${related.title}</h3>
                        <p class="related-card-meta">
                            ${related.showDate}
                            <c:if test="${not empty related.venueName}">
                                &nbsp;&#9679;&nbsp; ${related.venueName}
                            </c:if>
                        </p>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>
</c:if>

<%@ include file="footer.jsp" %>

<script>
    function openAuthForBooking() {
        var panel   = document.getElementById('authPanel');
        var overlay = document.getElementById('overlay');
        if (panel && overlay) {
            panel.classList.add('open');
            overlay.classList.add('active');
            document.body.style.overflow = 'hidden';
            if (typeof switchTab === 'function') switchTab('signin');
        }
    }
</script>

</body>
</html>
