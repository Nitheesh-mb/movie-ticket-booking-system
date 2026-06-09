<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CineBook - Movie Ticket Booking</title>
    
    

    
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <header>
        <div class="container navbar">
            <a href="${pageContext.request.contextPath}/" class="nav-brand">
                CineBook
            </a>
            
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">Home</a></li>
                <li><a href="${pageContext.request.contextPath}/movies">Movies</a></li>
                
                <c:if test="${not empty sessionScope.user}">
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <li><a href="${pageContext.request.contextPath}/admin/dashboard">Admin Dashboard</a></li>
                    </c:if>
                    <c:if test="${sessionScope.user.role == 'CUSTOMER'}">
                        <li><a href="${pageContext.request.contextPath}/booking-history">My Bookings</a></li>
                    </c:if>
                </c:if>
            </ul>
            
            <div class="nav-auth">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span style="color: var(--text-secondary); font-size: 0.9rem; font-weight: 500;">
                            Welcome, <strong style="color: #fff">${sessionScope.user.name}</strong>
                        </span>
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary btn-sm">Logout</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary btn-sm">Login</a>
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-primary btn-sm">Register</a>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="hamburger">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </header>

    <div class="container" style="margin-top: 100px;">
        
        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-error">
                ${requestScope.error}
            </div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-error">
                ${param.error}
            </div>
        </c:if>
        <c:if test="${not empty requestScope.success}">
            <div class="alert alert-success">
                ${requestScope.success}
            </div>
        </c:if>
        <c:if test="${not empty param.success}">
            <div class="alert alert-success">
                ${param.success}
            </div>
        </c:if>
    </div>

