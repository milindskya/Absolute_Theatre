<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmed | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/booking.css">
</head>
<body class="booking-page">

<%@ include file="header.jsp" %>

<div class="confirmed-page">

    <div class="confirmed-icon">
        <svg fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
            <polyline points="20 6 9 17 4 12"/>
        </svg>
    </div>

    <h1 class="confirmed-heading">Booking Confirmed!</h1>
    <p class="confirmed-sub">
        Your tickets for <strong>${show.title}</strong> have been booked successfully.
        See you at the theatre!
    </p>

    <div class="confirmed-card">
        <div class="confirmed-card-row">
            <span class="c-key">Booking ID</span>
            <span class="c-val">#AB-${bookingId}</span>
        </div>
        <div class="confirmed-card-row">
            <span class="c-key">Show</span>
            <span class="c-val">${show.title}</span>
        </div>
        <div class="confirmed-card-row">
            <span class="c-key">Date</span>
            <span class="c-val">${show.showDate}</span>
        </div>
        <div class="confirmed-card-row">
            <span class="c-key">Venue</span>
            <span class="c-val">${show.venueName}</span>
        </div>
        <div class="confirmed-card-row">
            <span class="c-key">Seats</span>
            <span class="c-val">${seatCount} seat(s)</span>
        </div>
        <div class="confirmed-card-row">
            <span class="c-key">Total Paid</span>
            <span class="c-val">NPR ${total}</span>
        </div>
    </div>

    <div style="display:flex;gap:16px;justify-content:center;flex-wrap:wrap;">
        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-primary">Go to My Dashboard</a>
        <a href="${pageContext.request.contextPath}/shows"
           class="btn btn-outline">Browse More Shows</a>
    </div>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>