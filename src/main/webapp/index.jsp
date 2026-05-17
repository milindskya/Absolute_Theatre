<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.absolutetheatre.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
    <style>
        .hero {
            position: relative;
            height: 100vh;
            background: #1A1A1A;
            display: flex;
            align-items: flex-end;
            padding-bottom: 80px;
            overflow: hidden;
        }
        .hero-bg {
		    position: absolute;
		    inset: 0;
		    /* Adds a dark tint over your image to ensure text is readable */
		    background: linear-gradient(135deg, rgba(26,26,46,0.8) 0%, rgb(0, 0, 0) 100%), 
		                url('${pageContext.request.contextPath}/images/bg.png');
		    background-size: cover;
		    background-position: center;
		    background-repeat: no-repeat;
		}
        .hero-content { position: relative; z-index: 2; padding: 0 40px; }
        .hero-content h1 {
            font-family: var(--font-display);
            font-size: clamp(3rem, 8vw, 6rem);
            font-weight: 900;
            color: var(--clr-white);
            line-height: 1.0;
            margin-bottom: 32px;
            opacity: 0.85;
        }
        .hero-content .btn-outline { border-color: rgba(255,255,255,0.7); color: var(--clr-white); }
        .hero-content .btn-outline:hover { background: var(--clr-white); color: var(--clr-primary); }

        .curated-section { padding: 80px 0; background: var(--clr-bg); }
        .curated-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px; }
        .curated-header .season-label {
            font-size: 0.72rem; font-weight: 600; letter-spacing: 0.15em;
            text-transform: uppercase; color: var(--clr-muted); margin-bottom: 6px;
        }
        .curated-header h2 { font-family: var(--font-display); font-size: 2.2rem; font-weight: 700; }
        .curated-tabs { display: flex; gap: 4px; }
        .curated-tab {
            padding: 8px 20px; border-radius: 20px; font-size: 0.82rem; font-weight: 500;
            cursor: pointer; border: 1px solid var(--clr-border); background: transparent;
            color: var(--clr-muted); transition: all var(--transition);
        }
        .curated-tab.active { background: var(--clr-primary); color: var(--clr-white); border-color: var(--clr-primary); }
        .curated-grid { display: grid; grid-template-columns: 1.5fr 1fr; gap: 20px; }
        .curated-featured { background: var(--clr-white); border-radius: var(--radius); overflow: hidden; }
        .curated-featured img { width: 100%; height: 280px; object-fit: cover; }
        .curated-featured-info { padding: 20px; }
        .curated-featured-info .series-label {
            font-size: 0.7rem; font-weight: 600; letter-spacing: 0.15em;
            text-transform: uppercase; color: var(--clr-muted); margin-bottom: 8px;
        }
        .curated-featured-info h3 { font-family: var(--font-display); font-size: 1.4rem; font-weight: 700; margin-bottom: 8px; }
        .curated-featured-info p { font-size: 0.88rem; color: var(--clr-muted); line-height: 1.6; }
        .curated-side { display: flex; flex-direction: column; gap: 16px; }
        .curated-side-card { padding: 24px; border-radius: var(--radius); flex: 1; }
        .curated-side-card.light { background: var(--clr-white); }
        .curated-side-card.dark { background: var(--clr-primary); color: var(--clr-white); }
        .curated-side-card .card-label {
            font-size: 0.68rem; font-weight: 600; letter-spacing: 0.15em;
            text-transform: uppercase; color: var(--clr-muted); margin-bottom: 10px;
        }
        .curated-side-card.dark .card-label { color: rgba(255,255,255,0.5); }
        .curated-side-card h3 { font-family: var(--font-display); font-size: 1.1rem; font-weight: 700; margin-bottom: 8px; }
        .curated-side-card p { font-size: 0.82rem; color: var(--clr-muted); margin-bottom: 14px; line-height: 1.5; }
        .curated-side-card.dark p { color: rgba(255,255,255,0.65); }
        .learn-more { font-size: 0.8rem; font-weight: 600; text-decoration: underline; color: var(--clr-primary); }
        .curated-side-card.dark .btn-outline { border-color: rgba(255,255,255,0.6); color: var(--clr-white); padding: 8px 20px; }
        .curated-side-card.dark .btn-outline:hover { background: var(--clr-white); color: var(--clr-primary); }

        .now-playing-section { padding: 80px 0; background: var(--clr-white); }
        .now-playing-section h2 { font-family: var(--font-display); font-size: 2.8rem; font-weight: 900; margin-bottom: 8px; }
        .now-playing-section .section-sub { color: var(--clr-muted); font-size: 0.9rem; margin-bottom: 40px; }
        .now-playing-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 32px; }
        .np-card { cursor: pointer; transition: transform var(--transition); }
        .np-card:hover { transform: translateY(-3px); }
        .np-card img { width: 100%; height: 220px; object-fit: cover; border-radius: var(--radius); margin-bottom: 14px; }
        .np-card-img-placeholder {
            width: 100%; height: 220px; background: #2d2d2d; border-radius: var(--radius);
            margin-bottom: 14px; display: flex; align-items: center; justify-content: center;
            color: rgba(255,255,255,0.2); font-size: 0.75rem;
        }
        .np-card .np-label { font-size: 0.7rem; font-weight: 600; letter-spacing: 0.15em; text-transform: uppercase; color: var(--clr-muted); margin-bottom: 6px; }
        .np-card h3 { font-family: var(--font-display); font-size: 1.2rem; font-weight: 700; margin-bottom: 6px; }
        .np-card .np-meta { font-size: 0.8rem; color: var(--clr-muted); }
        .np-empty { grid-column: 1 / -1; text-align: center; padding: 60px 0; color: var(--clr-muted); }
        .np-empty p { margin-bottom: 20px; font-size: 0.95rem; }
        .view-all-wrap { text-align: center; margin-top: 48px; }
        .view-all-link {
            font-size: 0.88rem; font-weight: 600; letter-spacing: 0.06em; color: var(--clr-primary);
            display: inline-flex; align-items: center; gap: 8px;
            border-bottom: 1px solid var(--clr-primary); padding-bottom: 2px; transition: gap var(--transition);
        }
        .view-all-link:hover { gap: 14px; }

        @media (max-width: 768px) {
            .curated-grid { grid-template-columns: 1fr; }
            .now-playing-grid { grid-template-columns: 1fr; }
            .hero-content h1 { font-size: 3rem; }
        }
    </style>
</head>
<body>

<%@ include file="/WEB-INF/pages/header.jsp" %>

<section class="hero">
    <div class="hero-bg"></div>
    <div class="hero-content">
        <h1>Experience<br>Something<br>Extraordinary</h1>
        <a href="${pageContext.request.contextPath}/shows" class="btn btn-outline">Explore What's On</a>
    </div>
</section>

<section class="curated-section">
    <div class="container">
        <div class="curated-header">
            <div>
                <p class="season-label">Season 2026</p>
                <h2>The Curated Stage</h2>
            </div>
            <div class="curated-tabs">
                <button class="curated-tab active">Events</button>
                <button class="curated-tab">Tours</button>
            </div>
        </div>
        <div class="curated-grid">
            <div class="curated-featured">
                <img src="${pageContext.request.contextPath}/images/main hall.jpg" alt="The Midnight Symphony">
                <div class="curated-featured-info">
                    <p class="series-label">Orchestral Series</p>
                    <h3>The Midnight Symphony</h3>
                    <p>A transformative journey through contemporary classical movements,
                       set against the backdrop of our heritage hall.</p>
                </div>
            </div>
            <div class="curated-side">
                <div class="curated-side-card light">
                    <p class="card-label">Members Exclusive</p>
                    <h3>Priority Booking is Now Open for Summer</h3>
                    <a href="#" class="learn-more">Learn More</a>
                </div>
                <div class="curated-side-card dark">
                    <p class="card-label">Limited Availability</p>
                    <h3>Backstage Heritage Tours</h3>
                    <p>Discover the hidden world behind the curtain of our historic theatre.</p>
                    <a href="#" class="btn btn-outline" style="font-size:0.78rem;padding:8px 20px;">Book Now</a>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="now-playing-section">
    <div class="container">
        <h2>Now Playing</h2>
        <p class="section-sub">Selected highlights from our current and upcoming production calendar.</p>
        <div class="now-playing-grid">
            <c:choose>
                <c:when test="${empty nowPlaying}">
                    <div class="np-empty">
                        <p>No upcoming shows at the moment. Check back soon!</p>
                        <a href="${pageContext.request.contextPath}/shows"
                           class="btn btn-primary" style="display:inline-block;">Browse All Shows</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="show" items="${nowPlaying}">
                        <div class="np-card"
                             onclick="window.location='${pageContext.request.contextPath}/show?id=${show.showId}'">
                            <c:choose>
                                <c:when test="${not empty show.thumbnailUrl}">
                                    <img src="${show.thumbnailUrl}" alt="${show.title}">
                                </c:when>
                                <c:when test="${not empty show.imageUrl}">
                                    <img src="${show.imageUrl}" alt="${show.title}">
                                </c:when>
                                <c:otherwise>
                                    <div class="np-card-img-placeholder">NO IMAGE</div>
                                </c:otherwise>
                            </c:choose>
                            <p class="np-label">${show.genre}</p>
                            <h3>${show.title}</h3>
                            <p class="np-meta">${show.showDate} &nbsp;&#9679;&nbsp; ${show.venueName}</p>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
        <div class="view-all-wrap">
            <a href="${pageContext.request.contextPath}/shows" class="view-all-link">
                View All Productions &rarr;
            </a>
        </div>
    </div>
</section>

<%@ include file="/WEB-INF/pages/footer.jsp" %>

<script>
    function togglePw(inputId) {
        var input = document.getElementById(inputId);
        if (input) input.type = input.type === 'password' ? 'text' : 'password';
    }
</script>

</body>
</html>
