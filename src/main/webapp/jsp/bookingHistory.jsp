<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<div class="container animate-on-scroll" style="margin-bottom: 80px;">
    <div class="section-header">
        <h2 class="section-title">My Booking History</h2>
        <a href="${pageContext.request.contextPath}/movies" class="btn btn-primary btn-sm">Book More Tickets</a>
    </div>

    <c:choose>
        <c:when test="${not empty bookings}">
            <div style="display: flex; flex-direction: column; gap: 24px;">
                <c:forEach var="booking" items="${bookings}">
                    <div style="background: var(--gradient-card); border: 1px solid var(--glass-border); border-radius: var(--radius-lg); padding: 30px; display: grid; grid-template-columns: 100px 1fr auto; gap: 30px; align-items: center; position: relative;">
                        
                        
                        <div style="border-radius: var(--radius-sm); overflow: hidden; border: 1px solid var(--glass-border); aspect-ratio: 2/3; height: 120px; background: #111430;">
                            <c:choose>
                                <c:when test="${not empty booking.moviePosterUrl}">
                                    <img src="${booking.moviePosterUrl}" alt="${booking.movieTitle}" style="width: 100%; height: 100%; object-fit: cover;">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/images/placeholder.jpg" alt="${booking.movieTitle}" style="width: 100%; height: 100%; object-fit: cover;">
                                </c:otherwise>
                            </c:choose>
                        </div>
                        
                        
                        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 20px;">
                            <div>
                                <span style="font-size: 0.75rem; color: var(--text-muted); font-weight: 600; text-transform: uppercase;">Booking Details</span>
                                <h3 style="font-size: 1.15rem; margin-top: 4px; margin-bottom: 4px; font-family: 'Outfit', sans-serif;">${booking.movieTitle}</h3>
                                <p style="color: var(--text-secondary); font-size: 0.85rem;">ID: <strong>${booking.bookingId}</strong></p>
                            </div>
                            
                            <div>
                                <span style="font-size: 0.75rem; color: var(--text-muted); font-weight: 600; text-transform: uppercase;">Theater & Show</span>
                                <p style="font-weight: 500; font-size: 0.95rem; margin-top: 4px; margin-bottom: 2px;">${booking.theaterName}</p>
                                <p style="color: var(--text-secondary); font-size: 0.85rem;">${booking.showDate} | ${booking.showTime}</p>
                            </div>

                            <div>
                                <span style="font-size: 0.75rem; color: var(--text-muted); font-weight: 600; text-transform: uppercase;">Seats & Price</span>
                                <p style="font-weight: 600; font-size: 0.95rem; color: var(--accent-gold); margin-top: 4px; margin-bottom: 2px;">${booking.seatsDisplay}</p>
                                <p style="color: var(--text-secondary); font-size: 0.85rem;">Total Paid: <strong>₹<fmt:formatNumber value="${booking.totalAmount}" maxFractionDigits="2" minFractionDigits="2" /></strong></p>
                            </div>
                        </div>

                        
                        <div style="display: flex; flex-direction: column; align-items: flex-end; gap: 16px; min-width: 150px;">
                            <c:choose>
                                <c:when test="${booking.status == 'BOOKED'}">
                                    <span class="badge badge-success">BOOKED</span>
                                    
                                    <div style="display: flex; gap: 10px;">
                                        <a href="${pageContext.request.contextPath}/booking-confirmation?id=${booking.bookingId}" class="btn btn-secondary btn-sm">View Ticket</a>
                                        
                                        
                                        <form action="${pageContext.request.contextPath}/cancel-booking" method="POST" style="margin: 0;" onsubmit="return confirm('Are you sure you want to cancel this booking? This will release your seats and cannot be undone.');">
                                            <input type="hidden" name="bookingId" value="${booking.bookingId}">
                                            <button type="submit" class="btn btn-danger btn-sm" style="background: rgba(239, 68, 68, 0.1); border: 1px solid var(--accent-red); color: var(--accent-red);">Cancel</button>
                                        </form>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-danger">CANCELLED</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div style="text-align: center; padding: 80px; background: var(--gradient-card); border: 1px solid var(--glass-border); border-radius: var(--radius-lg);">
                <p style="font-size: 1.25rem; color: var(--text-secondary); margin-bottom: 24px;">You have not booked any tickets yet.</p>
                <a href="${pageContext.request.contextPath}/movies" class="btn btn-primary">Browse Blockbusters</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<jsp:include page="footer.jsp" />

