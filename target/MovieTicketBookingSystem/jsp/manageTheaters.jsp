<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="adminHeader.jsp" />

<div class="admin-header">
    <h1 class="admin-title">Manage Theaters</h1>
    <button class="btn btn-primary" onclick="openModal('addTheaterModal')">+ Add New Theater</button>
</div>

<div class="table-responsive">
    <table class="data-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Theater Name</th>
                <th>Location</th>
                <th>Rows</th>
                <th>Columns</th>
                <th>Total Seats</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="theater" items="${theaters}">
                <tr>
                    <td>${theater.theaterId}</td>
                    <td style="font-weight: 600;">${theater.name}</td>
                    <td>${theater.location}</td>
                    <td>${theater.seatRows}</td>
                    <td>${theater.seatCols}</td>
                    <td style="font-weight: 600; color: var(--accent-cyan);">${theater.totalSeats}</td>
                    <td>
                        <div class="actions-cell">
                            <button class="btn btn-secondary btn-sm" 
                                    data-modal="editTheaterModal" 
                                    data-edit='{"theaterId":${theater.theaterId},"name":"${theater.name}","location":"${theater.location}","seatRows":${theater.seatRows},"seatCols":${theater.seatCols}}'>
                                Edit
                            </button>
                            
                            <form action="${pageContext.request.contextPath}/admin/delete-theater" method="POST" style="margin:0;">
                                <input type="hidden" name="theaterId" value="${theater.theaterId}">
                                <button type="submit" class="btn btn-danger btn-sm btn-delete">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            
            <c:if test="${empty theaters}">
                <tr>
                    <td colspan="7" style="text-align: center; color: var(--text-muted); padding: 30px;">No theaters available. Click "Add New Theater" to create.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<div id="addTheaterModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Add Theater</h3>
            <span class="modal-close" onclick="closeModal('addTheaterModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/add-theater" method="POST">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Theater Name</label>
                    <input type="text" name="name" class="form-control" placeholder="e.g., INOX Multiplex" required>
                </div>

                <div class="form-group">
                    <label class="form-label">Location</label>
                    <input type="text" name="location" class="form-control" placeholder="e.g., City Center Mall" required>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 20px;">
                    <div class="form-group">
                        <label class="form-label">Seat Rows (Letters A-Z)</label>
                        <input type="number" name="seatRows" class="form-control" placeholder="5" min="1" max="26" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Seat Columns (Numbers)</label>
                        <input type="number" name="seatCols" class="form-control" placeholder="10" min="1" max="30" required>
                    </div>
                </div>

                <div style="background: rgba(255, 255, 255, 0.02); border: 1px solid var(--glass-border); padding: 16px; border-radius: var(--radius-md); text-align: center;">
                    <span style="color: var(--text-secondary); font-size: 0.9rem;">Estimated Seating Capacity: </span>
                    <strong id="totalSeatsDisplay" style="color: var(--accent-cyan); font-size: 1.4rem; margin-left: 6px;">0</strong>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('addTheaterModal')">Cancel</button>
                <button type="submit" class="btn btn-primary">Add Theater</button>
            </div>
        </form>
    </div>
</div>

<div id="editTheaterModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Edit Theater</h3>
            <span class="modal-close" onclick="closeModal('editTheaterModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/edit-theater" method="POST">
            <input type="hidden" name="theaterId">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Theater Name</label>
                    <input type="text" name="name" class="form-control" required>
                </div>

                <div class="form-group">
                    <label class="form-label">Location</label>
                    <input type="text" name="location" class="form-control" required>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 20px;">
                    <div class="form-group">
                        <label class="form-label">Seat Rows (Letters A-Z)</label>
                        <input type="number" name="seatRows" class="form-control" min="1" max="26" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Seat Columns (Numbers)</label>
                        <input type="number" name="seatCols" class="form-control" min="1" max="30" required>
                    </div>
                </div>

                <div style="background: rgba(255, 255, 255, 0.02); border: 1px solid var(--glass-border); padding: 16px; border-radius: var(--radius-md); text-align: center;">
                    <span style="color: var(--text-secondary); font-size: 0.9rem;">Estimated Seating Capacity: </span>
                    <strong id="totalSeatsDisplayEdit" style="color: var(--accent-cyan); font-size: 1.4rem; margin-left: 6px;">0</strong>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('editTheaterModal')">Cancel</button>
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

