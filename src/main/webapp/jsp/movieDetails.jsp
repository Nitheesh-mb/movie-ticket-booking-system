<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp" />

<div class="container" style="margin-bottom: 80px; padding-top: 40px;">
    <div style="display: grid; grid-template-columns: 280px 1fr; gap: 40px; margin-bottom: 40px; align-items: start;">
        <div style="border-radius: var(--radius-md); overflow: hidden; border: 1px solid #334155; background: #0f172a; aspect-ratio: 2/3;">
            <c:choose>
                <c:when test="${not empty movie.posterUrl}">
                    <img src="${movie.posterUrl}" alt="${movie.title}" style="width: 100%; height: 100%; object-fit: cover;">
                </c:when>
                <c:otherwise>
                    <img src="${pageContext.request.contextPath}/images/placeholder.jpg" alt="${movie.title}" style="width: 100%; height: 100%; object-fit: cover;">
                </c:otherwise>
            </c:choose>
        </div>
        
        <div>
            <h1 style="font-size: 2.5rem; margin-bottom: 16px;">${movie.title}</h1>
            
            <div style="display: flex; flex-wrap: wrap; gap: 12px; margin-bottom: 20px;">
                <span class="btn btn-secondary btn-sm" style="cursor: default; pointer-events: none;">Genre: ${movie.genre}</span>
                <span class="btn btn-secondary btn-sm" style="cursor: default; pointer-events: none;">Language: ${movie.language}</span>
                <span class="btn btn-secondary btn-sm" style="cursor: default; pointer-events: none;">Duration: ${movie.formattedDuration}</span>
            </div>

            <div style="margin-bottom: 20px; font-size: 1.2rem; font-weight: 600; color: var(--accent-gold);">
                Rating: ${movie.avgRating} / 5.0
            </div>

            <p style="color: var(--text-secondary); font-size: 1rem; margin-bottom: 30px; max-width: 800px; line-height: 1.6;">
                ${movie.description}
            </p>
        </div>
    </div>

    <div style="background: var(--bg-primary); border: 1px solid #334155; border-radius: var(--radius-md); padding: 30px;">
        <h2 style="font-size: 1.6rem; margin-bottom: 20px;">Select Show & Theater</h2>
        
        <c:choose>
            <c:when test="${not empty shows}">
                <c:set var="lastDate" value="" />
                <c:forEach var="show" items="${shows}">
                    <c:if test="${show.showDate.toString() != lastDate}">
                        <c:set var="lastDate" value="${show.showDate.toString()}" />
                        
                        <h3 style="color: var(--accent-cyan); font-size: 1.2rem; margin-top: 24px; margin-bottom: 16px; border-bottom: 1px solid #334155; padding-bottom: 8px;">
                            Show Date: <fmt:formatDate value="${show.showDate}" pattern="EEEE, dd MMMM yyyy" />
                        </h3>
                    </c:if>
                    
                    <div style="display: flex; justify-content: space-between; align-items: center; padding: 16px; border-radius: var(--radius-md); background: #0f172a; border: 1px solid #334155; margin-bottom: 10px;">
                        <div>
                            <h4 style="font-size: 1.1rem; margin-bottom: 4px; color: #ffffff;">${show.theaterName}</h4>
                            <p style="color: var(--text-muted); font-size: 0.85rem;">Location: ${show.theaterLocation}</p>
                        </div>
                        
                        <div style="display: flex; align-items: center; gap: 30px;">
                            <div>
                                <span style="font-size: 1.2rem; font-weight: 700; color: #ffffff;">${show.formattedTime}</span>
                            </div>
                            
                            <div>
                                <span style="font-size: 1.15rem; font-weight: 700; color: var(--accent-gold);">₹<fmt:formatNumber value="${show.ticketPrice}" maxFractionDigits="2" minFractionDigits="2" /></span>
                            </div>
                            
                            <a href="${pageContext.request.contextPath}/select-seats?showId=${show.showId}" class="btn btn-primary btn-sm">Select Seats</a>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div style="text-align: center; padding: 30px; color: var(--text-muted);">
                    <p style="font-size: 1rem;">No showtimes scheduled for this movie.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="footer.jsp" />

