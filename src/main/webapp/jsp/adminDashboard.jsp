<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="adminHeader.jsp" />

<div class="admin-header">
    <h1 class="admin-title">Dashboard Overview</h1>
    <div style="color: var(--text-secondary); font-weight: 500;">
        Welcome back, <strong style="color: #fff">${sessionScope.user.name}</strong>
    </div>
</div>

<div class="stats-grid">
    <div class="stat-card">
        <div class="stat-info">
            <span class="stat-label">Total Movies</span>
            <span class="stat-number" data-target="${totalMovies}">0</span>
        </div>
        <div class="stat-icon-wrapper">Movies</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-info">
            <span class="stat-label">Total Customers</span>
            <span class="stat-number" data-target="${totalUsers}">0</span>
        </div>
        <div class="stat-icon-wrapper">Users</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-info">
            <span class="stat-label">Active Bookings</span>
            <span class="stat-number" data-target="${totalBookings}">0</span>
        </div>
        <div class="stat-icon-wrapper">Tickets</div>
    </div>
    
    <div class="stat-card">
        <div class="stat-info">
            <span class="stat-label">Total Revenue</span>
            <span class="stat-number" data-target="${totalRevenue}">₹0</span>
        </div>
        <div class="stat-icon-wrapper">Rs.</div>
    </div>
</div>

<div class="dashboard-grid">
    
    
    <div class="dashboard-panel">
        <div class="panel-header">
            <h2 class="panel-title">Recent Transactions</h2>
            <span style="font-size: 0.8rem; color: var(--text-muted);">Showing last 10 bookings</span>
        </div>
        
        <div class="table-responsive">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Booking ID</th>
                        <th>Customer</th>
                        <th>Movie</th>
                        <th>Seats</th>
                        <th>Amount</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="booking" items="${recentBookings}">
                        <tr>
                            <td style="font-weight: 600; color: var(--accent-cyan);">${booking.bookingId}</td>
                            <td>${booking.userName}</td>
                            <td>${booking.movieTitle}</td>
                            <td style="font-weight: 600; color: var(--accent-gold);">${booking.seatsDisplay}</td>
                            <td>₹<fmt:formatNumber value="${booking.totalAmount}" maxFractionDigits="2" minFractionDigits="2" /></td>
                            <td>
                                <c:choose>
                                    <c:when test="${booking.status == 'BOOKED'}">
                                        <span class="badge badge-success">BOOKED</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-danger">CANCELLED</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty recentBookings}">
                        <tr>
                            <td colspan="6" style="text-align: center; color: var(--text-muted);">No bookings recorded yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    
    <div class="dashboard-panel">
        <div class="panel-header">
            <h2 class="panel-title">Popular Movies</h2>
            <span style="font-size: 0.8rem; color: var(--text-muted);">Top 5</span>
        </div>
        
        <ul class="popular-movies-list">
            <c:forEach var="movie" items="${popularMovies}" varStatus="status">
                <li class="popular-movie-item">
                    <span class="popular-movie-rank">#${status.count}</span>
                    <div style="flex: 1;">
                        <span class="popular-movie-title">${movie.title}</span>
                        <div class="popular-movie-rating">
                            <fmt:formatNumber value="${movie.avgRating}" maxFractionDigits="1" minFractionDigits="1" />
                        </div>
                    </div>
                    <div class="popular-movie-stats">
                        <span class="popular-movie-bookings">${movie.genre}</span>
                        <p style="font-size: 0.75rem; color: var(--text-muted);">${movie.language}</p>
                    </div>
                </li>
            </c:forEach>
            
            <c:if test="${empty popularMovies}">
                <li style="text-align: center; color: var(--text-muted); padding: 20px 0;">No rating or booking data.</li>
            </c:if>
        </ul>
    </div>
</div>

</div> 

<script>var contextPath = '${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>

