<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="header.jsp" />

<div class="auth-page-wrapper">
    <div class="auth-card">
        <h2>Welcome Back</h2>
        <p>Sign in to your account to book tickets</p>
        
        <form action="${pageContext.request.contextPath}/login" method="POST" data-validate>
            <div class="form-group">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>
            </div>
            
            <div class="form-group">
                <label for="password" class="form-label">Password</label>
                <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required>
            </div>
            
            <button type="submit" class="btn btn-primary">Sign In</button>
            
            <div class="auth-footer-text">
                Don't have an account? <a href="${pageContext.request.contextPath}/register">Register</a>
            </div>
        </form>
    </div>
</div>

<jsp:include page="footer.jsp" />

