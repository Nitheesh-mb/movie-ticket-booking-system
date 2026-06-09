<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<style>
    @media print {
        header, footer, .no-print {
            display: none !important;
        }
        body {
            background: #ffffff;
            color: #000000;
        }
        .ticket-container {
            border: 2px dashed #000000 !important;
            box-shadow: none !important;
            background: #ffffff !important;
            color: #000000 !important;
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 !important;
            padding: 20px !important;
        }
        .ticket-title {
            color: #000000 !important;
        }
        .ticket-details span {
            color: #000000 !important;
        }
    }
</style>

<div class="container" style="margin-bottom: 80px; display: flex; flex-direction: column; align-items: center; padding-top: 40px;">
    
    <div style="width: 80px; height: 80px; border-radius: 50%; background: rgba(22, 163, 74, 0.2); border: 2px solid var(--accent-green); display: flex; align-items: center; justify-content: center; font-size: 2.5rem; margin-bottom: 24px;">

    </div>

    <h1 style="font-size: 2.2rem; margin-bottom: 8px; text-align: center;">Booking Confirmed!</h1>
    <p style="color: var(--text-secondary); text-align: center; margin-bottom: 40px;">
        Your tickets have been successfully reserved.
    </p>

    <div class="ticket-container" style="background: var(--bg-primary); border: 1px solid #334155; border-radius: var(--radius-md); padding: 40px; width: 100%; max-width: 500px; position: relative;">
        
        <div>
            <span style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.1em; color: var(--text-muted); font-weight: 600;">Booking ID</span>
            <h2 class="ticket-title" style="font-size: 1.8rem; color: var(--accent-cyan); margin-bottom: 24px;">${booking.bookingId}</h2>
            
            <div class="ticket-details" style="display: grid; grid-template-columns: 1fr; gap: 14px;">
                <div>
                    <p style="color: var(--text-muted); font-size: 0.8rem; margin-bottom: 2px;">MOVIE</p>
                    <span style="font-weight: 600; font-size: 1.15rem; color: #ffffff;">${booking.movieTitle}</span>
                </div>
                <div>
                    <p style="color: var(--text-muted); font-size: 0.8rem; margin-bottom: 2px;">THEATER</p>
                    <span style="font-weight: 500; color: #ffffff;">${booking.theaterName}</span>
                    <p style="color: var(--text-muted); font-size: 0.8rem; margin-top: 2px;">${booking.theaterLocation}</p>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px;">
                    <div>
                        <p style="color: var(--text-muted); font-size: 0.8rem; margin-bottom: 2px;">DATE & TIME</p>
                        <span style="font-weight: 500; color: #ffffff;">${booking.showDate} | ${booking.showTime}</span>
                    </div>
                    <div>
                        <p style="color: var(--text-muted); font-size: 0.8rem; margin-bottom: 2px;">SEATS (${booking.seatCount})</p>
                        <span style="font-weight: 600; color: var(--accent-gold);">${booking.seatsDisplay}</span>
                    </div>
                </div>
                
                <div style="border-top: 1px solid #334155; padding-top: 14px; margin-top: 10px;">
                    <p style="color: var(--text-muted); font-size: 0.8rem; margin-bottom: 2px;">TOTAL PAID</p>
                    <span style="font-weight: 700; font-size: 1.4rem; color: var(--accent-green);">₹<fmt:formatNumber value="${booking.totalAmount}" maxFractionDigits="2" minFractionDigits="2" /></span>
                </div>
            </div>
        </div>
    </div>

    <div class="no-print" style="display: flex; gap: 16px; margin-top: 40px;">
        <button onclick="window.print()" class="btn btn-secondary">
            Print Ticket
        </button>
        <a href="${pageContext.request.contextPath}/booking-history" class="btn btn-primary">
            View My Bookings
        </a>
        <a href="${pageContext.request.contextPath}/movies" class="btn btn-secondary">
            Back to Movies
        </a>
    </div>
</div>

<jsp:include page="footer.jsp" />

