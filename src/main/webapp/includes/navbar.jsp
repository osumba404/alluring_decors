<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<header class="mast">
    <a class="mast-brand" href="${pageContext.request.contextPath}/home">
        <span class="mast-mark">AD</span>
        <span class="mast-word">Alluring <em>Decors</em></span>
    </a>
    <button type="button" class="mast-toggle" aria-label="Open menu" aria-expanded="false" aria-controls="mastNav">
        <span></span><span></span><span></span>
    </button>
    <nav class="mast-nav" id="mastNav">
        <ul>
            <li><a href="${pageContext.request.contextPath}/home">Home</a></li>
            <li><a href="${pageContext.request.contextPath}/about.jsp">About</a></li>
            <li><a href="${pageContext.request.contextPath}/projects.jsp">Projects</a></li>
            <li><a href="${pageContext.request.contextPath}/services">Services</a></li>
            <li><a href="${pageContext.request.contextPath}/contact">Contact</a></li>
            <li><a href="${pageContext.request.contextPath}/feedback">Feedback</a></li>
            <li><a href="${pageContext.request.contextPath}/faq">FAQ</a></li>
            <c:choose>
                <c:when test="${sessionScope.user != null}">
                    <c:choose>
                        <c:when test="${sessionScope.user.role == 'admin'}">
                            <li class="mast-account"><a href="${pageContext.request.contextPath}/admin/dashboard">Studio desk</a></li>
                        </c:when>
                        <c:otherwise>
                            <li class="mast-account"><a href="${pageContext.request.contextPath}/client/dashboard">Account</a></li>
                        </c:otherwise>
                    </c:choose>
                    <li class="mast-account"><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
                </c:when>
                <c:otherwise>
                    <li class="mast-account"><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                    <li class="mast-account"><a href="${pageContext.request.contextPath}/register.jsp">Register</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </nav>
</header>
<script>
    (function () {
        var toggle = document.querySelector(".mast-toggle");
        if (!toggle) return;
        toggle.addEventListener("click", function () {
            var open = document.body.classList.toggle("mast-open");
            toggle.setAttribute("aria-expanded", open ? "true" : "false");
            toggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
        });
    })();
</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/motion.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/shell.css?v=2">
<script src="${pageContext.request.contextPath}/js/motion.js" defer></script>
