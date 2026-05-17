<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Review — ${show.title} | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/booking.css">
</head>
<body class="booking-page">

<%@ include file="header.jsp" %>

<!-- Progress -->
<div class="booking-progress">
    <div class="progress-step done">
        <div class="step-circle">1</div>
        <span class="step-label">Select Items</span>
    </div>
    <div class="progress-step done">
        <div class="step-circle">2</div>
        <span class="step-label">Select Seats</span>
    </div>
    <div class="progress-step active">
        <div class="step-circle">3</div>
        <span class="step-label">Review Cart</span>
    </div>
</div>

<div class="review-layout">

    <!-- Left -->
    <div>
        <h1 class="review-heading">Your<br>Selection.</h1>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <div class="review-card">
            <c:choose>
                <c:when test="${not empty show.thumbnailUrl}">
                    <img class="review-card-img" src="${show.thumbnailUrl}" alt="${show.title}">
                </c:when>
                <c:otherwise>
                    <div class="review-card-img-placeholder"></div>
                </c:otherwise>
            </c:choose>

            <div class="review-card-body">
                <p class="review-card-genre">${show.genre}</p>
                <h3 class="review-card-title">${show.title}</h3>
                <div class="review-card-detail-row">
                    <div>
                        <p class="detail-key">Date</p>
                        <p class="detail-val">${show.showDate}</p>
                    </div>
                    <div>
                        <p class="detail-key">Time</p>
                        <p class="detail-val">${show.showTime}</p>
                    </div>
                </div>
                <p class="review-card-seats">
                    <c:forEach var="seat" items="${selectedSeats}" varStatus="s">
                        Row ${seat.rowLabel}, Seat ${seat.seatNumber} (${seat.seatType})<c:if test="${!s.last}">, </c:if>
                    </c:forEach>
                </p>
                <div class="review-card-links">
                    <a href="${pageContext.request.contextPath}/booking/seats?showId=${show.showId}">
                        Edit Seats
                    </a>
                    <a href="${pageContext.request.contextPath}/booking?showId=${show.showId}">
                        Change Performance
                    </a>
                </div>
            </div>
            <button class="review-card-close">&times;</button>
        </div>

        <a href="${pageContext.request.contextPath}/shows" class="continue-link">
            &larr; Continue Exploring Performances
        </a>
    </div>

    <!-- Right: Order Summary -->
    <div class="order-summary">
        <h3>Order Summary</h3>

        <c:forEach var="seat" items="${selectedSeats}">
            <div class="order-line">
                <span class="order-line-label">
                    Row ${seat.rowLabel} Seat ${seat.seatNumber} (${seat.seatType})
                </span>
                <span class="order-line-val">NPR ${seat.price}</span>
            </div>
        </c:forEach>

        <hr class="order-divider">

        <div class="order-total-row">
            <span class="order-total-label">Total Amount</span>
            <span class="order-total-val">NPR ${total}</span>
        </div>

        <form action="${pageContext.request.contextPath}/booking/confirm" method="post">
            <button type="submit" class="btn-checkout">
                Proceed to Checkout &rarr;
            </button>
        </form>

        <div class="secure-label">
            <svg width="12" height="12" fill="none" stroke="currentColor"
                 stroke-width="2" viewBox="0 0 24 24">
                <rect x="3" y="11" width="18" height="11" rx="2"/>
                <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
            </svg>
            Secure SSL Checkout
        </div>
    </div>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>