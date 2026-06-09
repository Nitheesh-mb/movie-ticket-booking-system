<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="adminHeader.jsp" />

<div class="admin-header">
    <h1 class="admin-title">Manage Movies</h1>
    <button class="btn btn-primary" onclick="openModal('addMovieModal')">+ Add New Movie</button>
</div>

<div class="table-responsive">
    <table class="data-table">
        <thead>
            <tr>
                <th>ID</th>
                <th>Poster</th>
                <th>Title</th>
                <th>Genre</th>
                <th>Language</th>
                <th>Duration</th>
                <th>Rating</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="movie" items="${movies}">
                <tr>
                    <td>${movie.movieId}</td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty movie.posterUrl}">
                                <img src="${movie.posterUrl}" alt="${movie.title}" style="width: 45px; height: 60px; object-fit: cover; border-radius: var(--radius-sm); border: 1px solid var(--glass-border);">
                            </c:when>
                            <c:otherwise>
                                <img src="${pageContext.request.contextPath}/images/placeholder.jpg" alt="${movie.title}" style="width: 45px; height: 60px; object-fit: cover; border-radius: var(--radius-sm); border: 1px solid var(--glass-border);">
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="font-weight: 600;">${movie.title}</td>
                    <td>${movie.genre}</td>
                    <td>${movie.language}</td>
                    <td>${movie.formattedDuration}</td>
                    <td>
                        <c:choose>
                            <c:when test="${movie.avgRating > 0}">
                                <fmt:formatNumber value="${movie.avgRating}" maxFractionDigits="1" minFractionDigits="1" />
                            </c:when>
                            <c:otherwise>
                                <span style="color: var(--text-muted);">Unrated</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <div class="actions-cell">
                            
                            <c:set var="escDesc" value="${movie.description.replace('\"', '&quot;').replace('\\', '\\\\')}" />
                            <button class="btn btn-secondary btn-sm" 
                                    data-modal="editMovieModal" 
                                    data-edit='{"movieId":${movie.movieId},"title":"${movie.title}","genre":"${movie.genre}","language":"${movie.language}","duration":${movie.duration},"posterUrl":"${movie.posterUrl}","description":"${escDesc}"}'>
                                Edit
                            </button>
                            
                            <form action="${pageContext.request.contextPath}/admin/delete-movie" method="POST" style="margin:0;">
                                <input type="hidden" name="movieId" value="${movie.movieId}">
                                <button type="submit" class="btn btn-danger btn-sm btn-delete">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            
            <c:if test="${empty movies}">
                <tr>
                    <td colspan="8" style="text-align: center; color: var(--text-muted); padding: 30px;">No movies available. Click "Add New Movie" to populate.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>

<div id="addMovieModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Add Movie</h3>
            <span class="modal-close" onclick="closeModal('addMovieModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/add-movie" method="POST">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Title</label>
                    <div style="display: flex; gap: 8px;">
                        <input type="text" id="omdbTitleInput" name="title" class="form-control" placeholder="Enter movie title" required style="flex: 1;">
                        <button type="button" id="btnFetchOmdb" class="btn btn-secondary btn-sm" style="white-space: nowrap;">Fetch OMDb</button>
                    </div>
                    <span id="omdbFeedback" style="font-size: 0.8rem; display: block; margin-top: 4px;"></span>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Genre</label>
                        <select id="movieGenreSelect" name="genre" class="filter-select" required>
                            <option value="Action">Action</option>
                            <option value="Comedy">Comedy</option>
                            <option value="Drama">Drama</option>
                            <option value="Horror">Horror</option>
                            <option value="Romance">Romance</option>
                            <option value="Sci-Fi">Sci-Fi</option>
                            <option value="Thriller">Thriller</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Language</label>
                        <select id="movieLanguageSelect" name="language" class="filter-select" required>
                            <option value="English">English</option>
                            <option value="Hindi">Hindi</option>
                            <option value="Telugu">Telugu</option>
                            <option value="Tamil">Tamil</option>
                            <option value="Korean">Korean</option>
                            <option value="Japanese">Japanese</option>
                        </select>
                    </div>
                </div>
                
                <div style="display: grid; grid-template-columns: 150px 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Duration (mins)</label>
                        <input type="number" id="movieDurationInput" name="duration" class="form-control" placeholder="120" min="1" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Poster Image URL</label>
                        <input type="url" id="moviePosterUrlInput" name="posterUrl" class="form-control" placeholder="https://..." required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Description</label>
                    <textarea id="movieDescriptionInput" name="description" class="form-control" rows="4" placeholder="Enter movie summary..." style="resize: none;" required></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('addMovieModal')">Cancel</button>
                <button type="submit" class="btn btn-primary">Add Movie</button>
            </div>
        </form>
    </div>
</div>

<div id="editMovieModal" class="modal">
    <div class="modal-content animate-on-scroll">
        <div class="modal-header">
            <h3 class="modal-title">Edit Movie</h3>
            <span class="modal-close" onclick="closeModal('editMovieModal')">&times;</span>
        </div>
        <form action="${pageContext.request.contextPath}/admin/edit-movie" method="POST">
            <input type="hidden" name="movieId">
            <div class="modal-body">
                <div class="form-group">
                    <label class="form-label">Title</label>
                    <input type="text" name="title" class="form-control" required>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Genre</label>
                        <select name="genre" class="filter-select" required>
                            <option value="Action">Action</option>
                            <option value="Comedy">Comedy</option>
                            <option value="Drama">Drama</option>
                            <option value="Horror">Horror</option>
                            <option value="Romance">Romance</option>
                            <option value="Sci-Fi">Sci-Fi</option>
                            <option value="Thriller">Thriller</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Language</label>
                        <select name="language" class="filter-select" required>
                            <option value="English">English</option>
                            <option value="Hindi">Hindi</option>
                            <option value="Telugu">Telugu</option>
                            <option value="Tamil">Tamil</option>
                            <option value="Korean">Korean</option>
                            <option value="Japanese">Japanese</option>
                        </select>
                    </div>
                </div>
                
                <div style="display: grid; grid-template-columns: 150px 1fr; gap: 16px;">
                    <div class="form-group">
                        <label class="form-label">Duration (mins)</label>
                        <input type="number" name="duration" class="form-control" min="1" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Poster Image URL</label>
                        <input type="url" name="posterUrl" class="form-control" required>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="4" style="resize: none;" required></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" onclick="closeModal('editMovieModal')">Cancel</button>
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

