package com.moviebooking.filter;

import com.moviebooking.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(urlPatterns = {"/*"})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String path = httpRequest.getRequestURI().substring(httpRequest.getContextPath().length());

        boolean isStaticResource = path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/");
        boolean isPublicPage = path.equals("/") || path.equals("/index.jsp") || path.equals("/login") || 
                              path.equals("/register") || path.equals("/logout") || 
                              path.equals("/movies") || path.equals("/movie-detail");

        if (isStaticResource || isPublicPage) {
            chain.doFilter(request, response);
            return;
        }

        User user = (session != null) ? (User) session.getAttribute("user") : null;
        if (user == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?error=Please login to continue.");
            return;
        }

        if (path.startsWith("/admin/")) {
            if (!user.isAdmin()) {
                httpResponse.sendRedirect(httpRequest.getContextPath() + "/movies?error=Access denied. Admins only.");
                return;
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}

