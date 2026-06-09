<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.moviebooking.dao.MovieDAO" %>
<%@ page import="com.moviebooking.model.Movie" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    MovieDAO movieDAO = new MovieDAO();
    List<Movie> movies = movieDAO.getAllMovies();
    request.setAttribute("movies", movies);
%>

<jsp:include page="jsp/header.jsp" />

<section class="hero-section animate-on-scroll">
    <div class="hero-content">
        <h1 class="hero-title">Book Your Movie Experience</h1>
        <p class="hero-subtitle">Discover & book tickets for the latest blockbuster releases in premium theaters near you.</p>
        
        <form action="${pageContext.request.contextPath}/movies" method="GET" class="search-container">
            <input type="text" name="keyword" placeholder="Search movies, genres, languages..." class="search-input" id="movieSearchHome">
            <button type="submit" class="btn btn-primary" style="border-radius: var(--radius-md)">Search</button>
        </form>
    </div>
</section>

<section class="container animate-on-scroll" style="margin-bottom: 80px;">
    <div class="section-header">
        <h2 class="section-title">Now Showing</h2>
        <a href="${pageContext.request.contextPath}/movies" class="btn btn-secondary btn-sm">View All Movies</a>
    </div>

    <div class="movie-grid">
        <c:forEach var="movie" items="${movies}" varStatus="loop">
            
            <c:if test="${loop.index < 8}">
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
                                <span>⭐</span> <fmt:formatNumber value="${movie.avgRating}" maxFractionDigits="1" minFractionDigits="1" />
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
            </c:if>
        </c:forEach>
    </div>

    <c:if test="${empty movies}">
        <div style="text-align: center; padding: 40px; color: var(--text-muted);">
            <p style="font-size: 1.1rem; margin-bottom: 20px;">🎬 No movies are currently screening.</p>
            <c:if test="${not empty sessionScope.user && sessionScope.user.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/admin/movies" class="btn btn-primary">Add Movie</a>
            </c:if>
        </div>
    </c:if>
</section>

<jsp:include page="jsp/footer.jsp" />

