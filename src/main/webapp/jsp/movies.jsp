<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<div class="container animate-on-scroll">
    <div class="section-header">
        <h2 class="section-title">All Movies</h2>
    </div>

    
    <form action="${pageContext.request.contextPath}/movies" method="GET" class="filter-panel">
        <div class="filter-group">
            <label class="filter-label" for="keyword">Search</label>
            <input type="text" id="keyword" name="keyword" value="${param.keyword}" placeholder="Search movie title..." class="form-control" style="padding: 10px 16px;">
        </div>

        <div class="filter-group">
            <label class="filter-label" for="genre">Genre</label>
            <select name="genre" id="genre" class="filter-select">
                <option value="all">All Genres</option>
                <c:forEach var="g" items="${genres}">
                    <option value="${g}" ${param.genre == g ? 'selected' : ''}>${g}</option>
                </c:forEach>
            </select>
        </div>

        <div class="filter-group">
            <label class="filter-label" for="language">Language</label>
            <select name="language" id="language" class="filter-select">
                <option value="all">All Languages</option>
                <c:forEach var="l" items="${languages}">
                    <option value="${l}" ${param.language == l ? 'selected' : ''}>${l}</option>
                </c:forEach>
            </select>
        </div>

        <button type="submit" class="btn btn-primary" style="height: 47px; padding: 0 30px;">Apply Filters</button>
    </form>

    
    <div class="movie-grid" id="moviesContainer">
        <c:forEach var="movie" items="${movies}">
            <div class="movie-card">
                <div class="movie-poster-wrapper">
                    <c:choose>
                        <c:when test="${not empty movie.posterUrl}">
                            <img src="${movie.posterUrl}" alt="${movie.title}">
                        </c:when>
                        <c:otherwise>
                            <img src="${pageContext.request.contextPath}/images/placeholder.jpg" alt="${movie.title}">
                        </c:otherwise>
                    </c:choose>
                    
                    <c:if test="${movie.avgRating > 0}">
                        <div class="rating-badge">
                            <fmt:formatNumber value="${movie.avgRating}" maxFractionDigits="1" minFractionDigits="1" />
                        </div>
                    </c:if>
                </div>
                
                <div class="movie-info">
                    <h3 class="movie-title">${movie.title}</h3>
                    <div class="movie-meta">
                        <span class="movie-genre-text">${movie.genre}</span>
                        <span class="movie-lang-text">${movie.language}</span>
                    </div>
                    <p style="color: var(--text-muted); font-size: 0.85rem; margin-bottom: 20px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical;">
                        ${movie.description}
                    </p>
                    <a href="${pageContext.request.contextPath}/movie-detail?id=${movie.movieId}" class="btn btn-primary">Book Now</a>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${empty movies}">
        <div style="text-align: center; padding: 60px; color: var(--text-muted);">
            <p style="font-size: 1.2rem; margin-bottom: 20px;">No movies match your filter criteria.</p>
            <a href="${pageContext.request.contextPath}/movies" class="btn btn-secondary">Clear Filters</a>
        </div>
    </c:if>
</div>

<jsp:include page="footer.jsp" />

