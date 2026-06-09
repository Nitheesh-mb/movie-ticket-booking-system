<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Movie Booking Admin</title>
    
    

    
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css">
</head>
<body class="admin-layout">

    
    <div class="admin-sidebar">
        <div class="admin-logo">
            CineBook Admin
        </div>
        
        <ul class="admin-menu">
            <li class="${pageContext.request.requestURI.contains('adminDashboard') ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/admin/dashboard">
                    <span class="admin-menu-icon">[D]</span> Dashboard
                </a>
            </li>
            <li class="${pageContext.request.requestURI.contains('manageMovies') ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/admin/movies">
                    <span class="admin-menu-icon">[M]</span> Manage Movies
                </a>
            </li>
            <li class="${pageContext.request.requestURI.contains('manageTheaters') ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/admin/theaters">
                    <span class="admin-menu-icon">[T]</span> Manage Theaters
                </a>
            </li>
            <li class="${pageContext.request.requestURI.contains('manageShows') ? 'active' : ''}">
                <a href="${pageContext.request.contextPath}/admin/shows">
                    <span class="admin-menu-icon">[S]</span> Manage Shows
                </a>
            </li>
        </ul>
        
        <div class="admin-logout">
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary btn-sm" style="width: 100%;">
                Logout
            </a>
        </div>
    </div>

    
    <div class="admin-content">
        <div class="sidebar-toggle">
            <span onclick="document.querySelector('.admin-sidebar').classList.toggle('active')">☰</span>
        </div>
        
        
        <c:if test="${not empty requestScope.error}">
            <div class="alert alert-error" style="margin-top: 20px;">
                ${requestScope.error}
            </div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-error" style="margin-top: 20px;">
                ${param.error}
            </div>
        </c:if>
        <c:if test="${not empty requestScope.success}">
            <div class="alert alert-success" style="margin-top: 20px;">
                ${requestScope.success}
            </div>
        </c:if>
        <c:if test="${not empty param.success}">
            <div class="alert alert-success" style="margin-top: 20px;">
                ${param.success}
            </div>
        </c:if>

