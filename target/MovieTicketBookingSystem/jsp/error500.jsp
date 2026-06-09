<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<jsp:include page="header.jsp" />

<div class="container animate-on-scroll" style="margin-bottom: 80px; display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: 60vh;">
    <div style="font-size: 6rem; font-family: 'Outfit', sans-serif; font-weight: 800; background: var(--gradient-primary); -webkit-background-clip: text; -webkit-text-fill-color: transparent; margin-bottom: 16px;">
        500
    </div>
    <h2 style="font-size: 2rem; margin-bottom: 12px; font-family: 'Outfit', sans-serif;">Internal Server Error</h2>
    <p style="color: var(--text-secondary); text-align: center; max-width: 500px; margin-bottom: 40px;">
        Oops! Something went wrong on our end. Please try again later or contact support if the issue persists.
    </p>
    <div style="display: flex; gap: 16px;">
        <button onclick="location.reload()" class="btn btn-primary">Reload Page</button>
        <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">Back to Home</a>
    </div>
</div>

<jsp:include page="footer.jsp" />

