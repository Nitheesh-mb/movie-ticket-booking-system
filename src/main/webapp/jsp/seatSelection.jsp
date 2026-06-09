<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/seat.css">

<input type="hidden" id="ticketPrice" value="${show.ticketPrice}">
<input type="hidden" id="showId" value="${show.showId}">

<div class="container" style="margin-bottom: 80px; padding-top: 40px;">
    
    <div style="display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid #334155; padding-bottom: 20px; margin-bottom: 30px;">
        <div>
            <h1 style="font-size: 2.2rem; margin-bottom: 8px;">Select Seats</h1>
            <p style="color: var(--text-secondary); font-size: 0.95rem;">
                Movie: <strong>${show.movieTitle}</strong> | Theater: ${show.theaterName} (${show.theaterLocation})
            </p>
        </div>
        <div style="text-align: right;">
            <p style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 4px;">SHOWTIME</p>
            <h3 style="color: var(--accent-cyan); font-size: 1.4rem;">
                <fmt:formatDate value="${show.showDate}" pattern="EEE, d MMM" /> | ${show.formattedTime}
            </h3>
        </div>
    </div>

    <div class="seating-wrapper">
        
        <div class="seating-area">
            
            <div class="screen-container">
                <div class="screen-indicator"></div>
                <div class="screen-label">Screen This Way</div>
            </div>

            <div class="seats-grid-wrapper">
                <c:set var="alphabet" value="ABCDEFGHIJKLMNOPQRSTUVWXYZ" />
                
                <c:forEach var="rowIdx" begin="0" end="${seatRows - 1}" varStatus="rowStatus">
                    <c:set var="rowLetter" value="${alphabet.substring(rowIdx, rowIdx + 1)}" />
                    
                    <div class="seat-row">
                        <div class="row-label">${rowLetter}</div>
                        
                        <c:forEach var="colIdx" begin="1" end="${seatCols}">
                            <c:set var="seatId" value="${rowLetter}${colIdx}" />
                            
                            <c:set var="isBooked" value="false" />
                            <c:forEach var="bs" items="${bookedSeats}">
                                <c:if test="${bs == seatId}">
                                    <c:set var="isBooked" value="true" />
                                </c:if>
                            </c:forEach>
                            
                            <c:choose>
                                <c:when test="${isBooked}">
                                    <div class="seat booked" title="Booked">${colIdx}</div>
                                </c:when>
                                <c:otherwise>
                                    <div class="seat available" data-seat="${seatId}" title="Seat ${seatId}">${colIdx}</div>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </div>
                </c:forEach>
            </div>

            <div class="legend-container">
                <div class="legend-item">
                    <div class="seat available"></div> Available
                </div>
                <div class="legend-item">
                    <div class="seat selected"></div> Selected
                </div>
                <div class="legend-item">
                    <div class="seat booked"></div> Booked
                </div>
            </div>
        </div>

        <div class="seating-summary-card">
            <div class="show-summary-details">
                <h3 class="show-summary-title">Booking Summary</h3>
                <div class="show-summary-meta">
                    <span>Movie: <strong>${show.movieTitle}</strong></span>
                    <span>Theater: <strong>${show.theaterName}</strong></span>
                    <span>Date: <strong><fmt:formatDate value="${show.showDate}" pattern="EEE, dd MMM yyyy" /></strong></span>
                    <span>Time: <strong>${show.formattedTime}</strong></span>
                </div>
            </div>

            <div class="bill-details">
                <div class="bill-row">
                    <span class="bill-label">Ticket Price</span>
                    <span class="bill-value">₹<fmt:formatNumber value="${show.ticketPrice}" maxFractionDigits="2" minFractionDigits="2" /></span>
                </div>
                <div class="bill-row">
                    <span class="bill-label">Selected Seats</span>
                    <span class="bill-value" id="selectedSeats">None</span>
                </div>
                <div class="bill-row">
                    <span class="bill-label">Seats Count</span>
                    <span class="bill-value" id="selectedCount">0</span>
                </div>
                <div class="bill-row total">
                    <span class="bill-label">Total Price</span>
                    <span class="bill-value" id="totalAmount">₹0.00</span>
                </div>
            </div>

            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <button type="button" class="btn btn-primary" id="bookBtn" disabled>Confirm Booking</button>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login?error=Please login to book tickets." class="btn btn-primary">Login to Book</a>
                </c:otherwise>
            </c:choose>
            <a href="${pageContext.request.contextPath}/movie-detail?id=${show.movieId}" class="btn btn-secondary" style="margin-top: 12px">Cancel</a>
        </div>
    </div>
</div>

<form id="bookingForm" action="${pageContext.request.contextPath}/book-ticket" method="POST" style="display:none;">
    <input type="hidden" name="showId" value="${show.showId}">
    <input type="hidden" name="seats" id="seatsInput">
</form>

<script src="${pageContext.request.contextPath}/js/seatSelection.js"></script>
<jsp:include page="footer.jsp" />

