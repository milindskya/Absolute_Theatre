<!DOCTYPE html>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.absolutetheatre.model.User" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Dashboard | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
</head>
<body>

<%@ include file="header.jsp" %>

<main>
    <section class="dashboard-hero">
        <div class="container">
            <h1>Welcome back, ${user.fullName}!</h1>
            <p>Explore upcoming performances and manage your bookings.</p>
        </div>
    </section>

    <section class="dashboard-section">
        <div class="container">
            <div class="section-header">
                <h2>Upcoming Shows</h2>
                <a href="${pageContext.request.contextPath}/shows">View all &rarr;</a>
            </div>

            <c:choose>
                <c:when test="${empty upcomingShows}">
                    <div class="empty-state">
                        <p>No upcoming shows available right now. Check back soon!</p>
                        <a href="${pageContext.request.contextPath}/shows" class="btn btn-primary">Browse Shows</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="shows-grid">
                        <c:forEach var="show" items="${upcomingShows}">
                            <div class="show-card">
                                <c:choose>
                                    <c:when test="${not empty show.thumbnailUrl}">
                                        <img src="${show.thumbnailUrl}" alt="${show.title}">
                                    </c:when>
                                    <c:when test="${not empty show.imageUrl}">
                                        <img src="${show.imageUrl}" alt="${show.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <div style="width:100%;height:200px;background:#2d2d2d;
                                                    display:flex;align-items:center;justify-content:center;
                                                    color:rgba(255,255,255,0.2);font-size:0.75rem;">NO IMAGE</div>
                                    </c:otherwise>
                                </c:choose>
                                <div class="show-card-info">
                                    <p class="genre">${show.genre}</p>
                                    <h3>${show.title}</h3>
                                    <p class="date">${show.showDate} &nbsp;|&nbsp; ${show.showTime}</p>
                                    <p class="venue">${show.venueName}</p>
                                    <p class="price">NPR ${show.price}</p>
                                    <br>
                                    <a href="${pageContext.request.contextPath}/show?id=${show.showId}"
                                       class="btn btn-primary">Book Now</a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
</main>

<%@ include file="footer.jsp" %>

</body>
</html>
