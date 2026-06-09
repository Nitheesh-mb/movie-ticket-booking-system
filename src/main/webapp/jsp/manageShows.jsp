<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="adminHeader.jsp" />

<div class="admin-header">
    <h1 class="admin-title">Manage Shows</h1>
    <button class="btn btn-primary" onclick="openModal('addShowModal')">+ Schedule New Show</button>
</div>

<div class="table-responsive">
    <table class="data-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Movie Title</th>
                <th>Theater</th>
                <th>Show Date</th>
                <th>Show Time</th>
                <th>Ticket Price</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="show" items="${shows}">
                <tr>
                    <td>${show.showId}</td>
                    <td style="font-weight: 600;">${show.movieTitle}</td>
                    <td>${show.theaterName}</td>
                    <td>${show.showDate}</td>
                    <td style="font-weight: 600; color: var(--accent-cyan);">${show.formattedTime}</td>
                    <td style="font-weight: 600; color: var(--accent-gold);">₹<fmt:formatNumber value="${show.ticketPrice}" maxFractionDigits="2" minFractionDigits="2" /></td>
                    <td>
                        <div class="actions-cell">
                            <button class="btn btn-secondary btn-sm" 
                                    data-modal="editShowModal" 
                                    data-edit='{"showId":${show.showId},"movieId":${show.movieId},"theaterId":${show.theaterId},"showDate":"${show.showDate}","showTime":"${show.showTime.toString().substring(0, 5)}","ticketPrice":${show.ticketPrice}}'>
                                Edit
                            </button>
                            
                            <form action="${pageContext.request.contextPath}/admin/delete-show" method="POST" style="margin:0;">
                                <input type="hidden" name="showId" value="${show.showId}">
                                <button type="submit" class="btn btn-danger btn-sm btn-delete">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            
            <c:if test="${empty shows}">
                <tr>
                    <td colspan="7" style="text-align: center; color: var(--text-muted); padding: 30px;">No shows scheduled. Click "Schedule New Show" to create.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<div id="addShowModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Schedule Show</h3>
            <span class="modal-close" onclick="closeModal('addShowModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/add-show" method="POST">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Select Movie</label>
                    <select name="movieId" class="filter-select" required>
                        <c:forEach var="movie" items="${movies}">
                            <option value="${movie.movieId}">${movie.title} (${movie.language})</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label class="form-label">Select Theater</label>
                    <select name="theaterId" class="filter-select" required>
                        <c:forEach var="theater" items="${theaters}">
                            <option value="${theater.theaterId}">${theater.name} (Cap: ${theater.totalSeats})</option>
                        </c:forEach>
                    </select>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Show Date</label>
                        <input type="date" name="showDate" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Show Time</label>
                        <input type="time" name="showTime" class="form-control" required>
                    </div>
                </div>

                <div class="form-group" style="max-width: 200px;">
                    <label class="form-label">Ticket Price (₹)</label>
                    <input type="number" name="ticketPrice" class="form-control" placeholder="250.00" step="0.01" min="1" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('addShowModal')">Cancel</button>
                <button type="submit" class="btn btn-primary">Schedule Show</button>
            </div>
        </form>
    </div>
</div>

<div id="editShowModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Edit Show Schedule</h3>
            <span class="modal-close" onclick="closeModal('editShowModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/edit-show" method="POST">
            <input type="hidden" name="showId">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Select Movie</label>
                    <select name="movieId" class="filter-select" required>
                        <c:forEach var="movie" items="${movies}">
                            <option value="${movie.movieId}">${movie.title} (${movie.language})</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label class="form-label">Select Theater</label>
                    <select name="theaterId" class="filter-select" required>
                        <c:forEach var="theater" items="${theaters}">
                            <option value="${theater.theaterId}">${theater.name}</option>
                        </c:forEach>
                    </select>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Show Date</label>
                        <input type="date" name="showDate" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Show Time</label>
                        <input type="time" name="showTime" class="form-control" required>
                    </div>
                </div>

                <div class="form-group" style="max-width: 200px;">
                    <label class="form-label">Ticket Price (₹)</label>
                    <input type="number" name="ticketPrice" class="form-control" step="0.01" min="1" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('editShowModal')">Cancel</button>
                <button type="submit" class="btn btn-primary">Save Changes</button>
            </div>
        </form>
    </div>
</div>

</div> 

<script>var contextPath = '${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>

