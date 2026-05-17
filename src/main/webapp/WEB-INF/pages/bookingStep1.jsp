<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book — ${show.title} | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/booking.css">
</head>
<body class="booking-page">

<%@ include file="header.jsp" %>

<!-- Progress -->
<div class="booking-progress">
    <div class="progress-step active">
        <div class="step-circle">1</div>
        <span class="step-label">Select Items</span>
    </div>
    <div class="progress-step">
        <div class="step-circle">2</div>
        <span class="step-label">Review Cart</span>
    </div>
    <div class="progress-step">
        <div class="step-circle">3</div>
        <span class="step-label">Checkout</span>
    </div>
</div>

<div class="booking-layout">

    <!-- Left: Show Info -->
    <div class="booking-show-panel">
        <c:choose>
            <c:when test="${not empty show.thumbnailUrl}">
                <img class="booking-show-img" src="${show.thumbnailUrl}" alt="${show.title}">
            </c:when>
            <c:when test="${not empty show.imageUrl}">
                <img class="booking-show-img" src="${show.imageUrl}" alt="${show.title}">
            </c:when>
            <c:otherwise>
                <div class="booking-show-img-placeholder">NO IMAGE</div>
            </c:otherwise>
        </c:choose>
        <h2 class="booking-show-title">${show.title}</h2>
        <p class="booking-show-desc">${show.description}</p>
    </div>

    <!-- Right: Date/Time Selection -->
    <div class="booking-content">

        <!-- Promo Code -->
        <div class="promo-accordion">
            <div class="promo-accordion-header" id="promoHeader">
                I have a pre-sale or promotional code
                <span class="plus">+</span>
            </div>
            <div class="promo-accordion-body" id="promoBody">
                <div class="promo-input-row">
                    <input type="text" placeholder="Enter promo code">
                    <button type="button">Apply</button>
                </div>
            </div>
        </div>

        <!-- Calendar -->
        <div class="booking-calendar-header">
            <h3 id="calMonthYear"></h3>
            <div>
                <button class="cal-nav-btn" id="prevMonth">&#8249;</button>
                <button class="cal-nav-btn" id="nextMonth">&#8250;</button>
            </div>
        </div>

        <table class="calendar-grid">
            <thead>
                <tr>
                    <th>Sun</th><th>Mon</th><th>Tue</th>
                    <th>Wed</th><th>Thu</th><th>Fri</th><th>Sat</th>
                </tr>
            </thead>
            <tbody id="calBody"></tbody>
        </table>

        <!-- Legend -->
        <div class="cal-legend">
            <div class="legend-item">
                <div class="legend-dot available"></div> Available
            </div>
            <div class="legend-item">
                <div class="legend-dot selected"></div> Selected
            </div>
            <div class="legend-item">
                <div class="legend-dot unavailable"></div> No Availability
            </div>
        </div>

        <!-- Selected Date -->
        <div id="selectedDateSection" style="display:none;">
            <p class="selected-date-label" id="selectedDateLabel"></p>
            <div class="time-slots">
                <div class="time-slot active" id="timeSlot">
                    <span class="time-val">${show.showTime}</span>
                    <span class="time-status">Available</span>
                </div>
            </div>
        </div>

        <!-- Actions -->
        <div class="booking-actions">
            <button class="btn-booking-cancel"
                    onclick="window.location='${pageContext.request.contextPath}/show?id=${show.showId}'">
                Cancel
            </button>
            <a href="${pageContext.request.contextPath}/booking/seats?showId=${show.showId}"
               class="btn-booking-next" id="nextBtn">
                Next &rarr;
            </a>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script>
    // Show date from server
    const showDateStr = "${show.showDate}";
    const showDate = new Date(showDateStr + "T00:00:00");

    let currentYear  = showDate.getFullYear();
    let currentMonth = showDate.getMonth();
    let selectedDate = null;

    function renderCalendar() {
        const monthNames = ["January","February","March","April","May","June",
                            "July","August","September","October","November","December"];
        document.getElementById('calMonthYear').textContent =
            monthNames[currentMonth] + ' ' + currentYear;

        const firstDay = new Date(currentYear, currentMonth, 1).getDay();
        const daysInMonth = new Date(currentYear, currentMonth + 1, 0).getDate();

        let html = '<tr>';
        let dayCount = 0;

        for (let i = 0; i < firstDay; i++) {
            html += '<td></td>';
            dayCount++;
        }

        for (let d = 1; d <= daysInMonth; d++) {
            const thisDate = new Date(currentYear, currentMonth, d);
            const isShowDate = (thisDate.toDateString() === showDate.toDateString());
            const isSelected = selectedDate &&
                               (thisDate.toDateString() === selectedDate.toDateString());
            const isPast = thisDate < new Date(new Date().setHours(0,0,0,0));

            let cls = 'cal-day';
            if (isSelected) cls += ' selected';
            else if (isShowDate) cls += ' available';
            else cls += ' unavailable';

            const clickable = isShowDate && !isPast;
            html += '<td><button class="' + cls + '" ' +
                    (clickable ? 'onclick="selectDate(' + currentYear + ',' + currentMonth + ',' + d + ')"' : 'disabled') +
                    '>' + d + (isShowDate && !isPast ? '<br><span style="font-size:0.5rem;letter-spacing:0.05em;display:block;">SELECTED</span>' : '') +
                    '</button></td>';

            dayCount++;
            if (dayCount % 7 === 0 && d < daysInMonth) html += '</tr><tr>';
        }

        while (dayCount % 7 !== 0) {
            html += '<td></td>';
            dayCount++;
        }
        html += '</tr>';
        document.getElementById('calBody').innerHTML = html;
    }

    function selectDate(y, m, d) {
        selectedDate = new Date(y, m, d);
        const days = ["Sunday","Monday","Tuesday","Wednesday","Thursday","Friday","Saturday"];
        const months = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
        document.getElementById('selectedDateLabel').textContent =
            'Selected event date: ' + days[selectedDate.getDay()] + ' ' +
            months[m] + ' ' + d + ' ' + y;
        document.getElementById('selectedDateSection').style.display = 'block';
        renderCalendar();
    }

    document.getElementById('prevMonth').addEventListener('click', function() {
        currentMonth--;
        if (currentMonth < 0) { currentMonth = 11; currentYear--; }
        renderCalendar();
    });

    document.getElementById('nextMonth').addEventListener('click', function() {
        currentMonth++;
        if (currentMonth > 11) { currentMonth = 0; currentYear++; }
        renderCalendar();
    });

    // Auto select the show date
    selectDate(showDate.getFullYear(), showDate.getMonth(), showDate.getDate());
    renderCalendar();

    // Promo accordion
    document.getElementById('promoHeader').addEventListener('click', function() {
        this.classList.toggle('open');
        document.getElementById('promoBody').classList.toggle('open');
    });
</script>

</body>
</html>