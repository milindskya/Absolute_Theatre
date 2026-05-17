<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seats — ${show.title} | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/booking.css">
</head>
<body class="booking-page" style="padding-bottom:100px;">

<%@ include file="header.jsp" %>

<!-- Progress -->
<div class="booking-progress">
    <div class="progress-step done">
        <div class="step-circle">1</div>
        <span class="step-label">Select Items</span>
    </div>
    <div class="progress-step active">
        <div class="step-circle">2</div>
        <span class="step-label">Select Seats</span>
    </div>
    <div class="progress-step">
        <div class="step-circle">3</div>
        <span class="step-label">Checkout</span>
    </div>
</div>

<div class="seatmap-layout">

    <!-- Left: Summary + Legend -->
    <div>
        <h1 class="seatmap-heading">Select<br>Seats</h1>
        <div class="booking-summary-card">
            <div class="summary-row">
                <p class="summary-key">Production</p>
                <p class="summary-val">${show.title}</p>
            </div>
            <hr class="summary-divider">
            <div class="summary-row">
                <p class="summary-key">Date</p>
                <p class="summary-val">${show.showDate}</p>
            </div>
            <div class="summary-row">
                <p class="summary-key">Time</p>
                <p class="summary-val">${show.showTime}</p>
            </div>
            <hr class="summary-divider">
            <div class="legend-section">
                <p class="legend-title">Legend</p>
                <div class="legend-row">
                    <div class="legend-seat available"></div> Available
                </div>
                <div class="legend-row">
                    <div class="legend-seat selected"></div> Selected
                </div>
                <div class="legend-row">
                    <div class="legend-seat booked"></div> Sold Out
                </div>
            </div>
        </div>
    </div>

    <!-- Right: Seat Map -->
    <div class="seatmap-container">
        <div class="stage-label">
            <div class="stage-bar"></div>
        </div>
        <p class="stage-text">Stage</p>

        <%-- Group seats by row --%>
        <%
            java.util.List<java.util.Map<String,Object>> seatList =
                (java.util.List<java.util.Map<String,Object>>) request.getAttribute("seats");
            java.util.Map<String, java.util.List<java.util.Map<String,Object>>> rowMap = new java.util.LinkedHashMap<>();
            if (seatList != null) {
                for (java.util.Map<String,Object> seat : seatList) {
                    String row = (String) seat.get("rowLabel");
                    rowMap.computeIfAbsent(row, k -> new java.util.ArrayList<>()).add(seat);
                }
            }
        %>

        <% for (java.util.Map.Entry<String, java.util.List<java.util.Map<String,Object>>> entry : rowMap.entrySet()) { %>
            <div class="seat-row">
                <span class="row-label-text"><%= entry.getKey() %></span>
                <% for (java.util.Map<String,Object> seat : entry.getValue()) {
                    boolean booked = (Boolean) seat.get("booked");
                    int seatId = (Integer) seat.get("seatId");
                    int seatNum = (Integer) seat.get("seatNumber");
                    String seatType = (String) seat.get("seatType");
                %>
                    <button class="seat-btn <%= booked ? "booked" : "available" %>"
                            <%= booked ? "disabled" : "" %>
                            data-seat-id="<%= seatId %>"
                            data-seat-type="<%= seatType %>"
                            title="<%= entry.getKey() %><%= seatNum %> (<%= seatType %>)"
                            <%= booked ? "" : "onclick=\"toggleSeat(this)\"" %>>
                        <% if (!booked) { %><%= seatNum %><% } %>
                    </button>
                <% } %>
                <span class="row-label-text"><%= entry.getKey() %></span>
            </div>
        <% } %>

        <p class="stalls-text">Stalls Entrance</p>
    </div>
</div>

<!-- Bottom Bar -->
<form action="${pageContext.request.contextPath}/booking/review" method="post" id="seatForm">
    <input type="hidden" name="showId" value="${show.showId}">
    <div id="seatInputs"></div>

    <div class="seatmap-bottom-bar">
        <div class="seatmap-bottom-info">
            <div class="info-group">
                <p class="info-key">Selected Seats</p>
                <p class="info-val" id="selectedSeatsDisplay">None</p>
            </div>
            <div class="info-group">
                <p class="info-key">Total Price</p>
                <p class="info-val" id="totalPriceDisplay">NPR 0</p>
            </div>
        </div>
        <button type="submit" class="btn-booking-next" id="nextStepBtn" disabled>
            Next Step &rarr;
        </button>
    </div>
</form>

<%@ include file="footer.jsp" %>

<script>
    const pricePerSeat = ${show.price};
    let selectedSeats  = [];

    function toggleSeat(btn) {
        const seatId   = btn.dataset.seatId;
        const seatType = btn.dataset.seatType;
        const title    = btn.title;
        const idx      = selectedSeats.findIndex(s => s.id === seatId);

        if (idx > -1) {
            selectedSeats.splice(idx, 1);
            btn.classList.remove('selected');
            btn.classList.add('available');
        } else {
            selectedSeats.push({ id: seatId, type: seatType, label: title });
            btn.classList.remove('available');
            btn.classList.add('selected');
        }
        updateBar();
    }

    function updateBar() {
        const total = selectedSeats.length * pricePerSeat;
        document.getElementById('selectedSeatsDisplay').textContent =
            selectedSeats.length > 0
                ? selectedSeats.map(s => s.label.split(' ')[0]).join(', ')
                : 'None';
        document.getElementById('totalPriceDisplay').textContent =
            'NPR ' + total.toFixed(2);

        const btn = document.getElementById('nextStepBtn');
        btn.disabled = selectedSeats.length === 0;

        // Update hidden inputs
        const container = document.getElementById('seatInputs');
        container.innerHTML = '';
        selectedSeats.forEach(function(s) {
            const inp = document.createElement('input');
            inp.type  = 'hidden';
            inp.name  = 'seatIds';
            inp.value = s.id;
            container.appendChild(inp);
        });
    }
</script>

</body>
</html>