<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ContentBean" %>
<%@ page import="java.util.Map" %>
<%
    ContentBean contentBean = new ContentBean();
    String aboutContent = contentBean.getContentByKey("about_us");
    Map<String, String> allContent = contentBean.getAllContent();
    request.setAttribute("aboutContent", aboutContent);
    request.setAttribute("allContent", allContent);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Alluring Decors</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="css/modern-ui.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <main>
        <!-- Hero Section -->
        <section class="contact-hero">
            <div class="container">
                <h1 class="fade-in">About Alluring Decors</h1>
                <p class="fade-in">Transforming spaces, creating dreams, and bringing your vision to life</p>
            </div>
        </section>

        <!-- Content Sections -->
        <c:choose>
            <c:when test="${not empty allContent}">
                <section class="story-list">
                    <c:forEach var="content" items="${allContent}">
                        <article class="story-block">
                            <h3>
                                <c:choose>
                                    <c:when test="${content.key.contains('mission')}"><i class="fas fa-bullseye"></i></c:when>
                                    <c:when test="${content.key.contains('vision')}"><i class="fas fa-eye"></i></c:when>
                                    <c:when test="${content.key.contains('about')}"><i class="fas fa-info-circle"></i></c:when>
                                    <c:when test="${content.key.contains('service')}"><i class="fas fa-cogs"></i></c:when>
                                    <c:otherwise><i class="fas fa-star"></i></c:otherwise>
                                </c:choose>
                                ${content.key.replace('_', ' ')}
                            </h3>
                            <p>${content.value}</p>
                        </article>
                    </c:forEach>
                </section>
            </c:when>
            <c:otherwise>
                <section style="padding: 4rem 5%; text-align: center;">
                    <div class="atelier-card" style="max-width: 560px; margin: 0 auto; padding: 2.5rem;">
                        <i class="fas fa-info-circle" style="color: #D4AF37; font-size: 1.4rem;"></i>
                        <h3 style="color: var(--primary); margin-bottom: 1rem;">Content Coming Soon</h3>
                        <p style="color: var(--text-light); margin-bottom: 2rem;">We're updating our about section with exciting new content. Please check back soon!</p>
                        <a href="${pageContext.request.contextPath}/contact" class="btn btn-primary">Contact Us</a>
                    </div>
                </section>
            </c:otherwise>
        </c:choose>

        <!-- Values Section -->
        <section class="values-row">
            <div>
                <i class="fas fa-lightbulb"></i>
                <h4>Innovation</h4>
                <p>We look for quieter, more precise ways to shape a room, then build them with current materials and methods.</p>
            </div>
            <div>
                <i class="fas fa-handshake"></i>
                <h4>Integrity</h4>
                <p>Clear fees, plain language, and a schedule you can follow from the first conversation to handover.</p>
            </div>
            <div>
                <i class="fas fa-gem"></i>
                <h4>Excellence</h4>
                <p>Materials, joinery, and lighting are specified together so the finished room holds one standard.</p>
            </div>
        </section>
    </main>

    <jsp:include page="includes/footer.jsp" />

    <script>
        // Add hover effects to content items
        document.addEventListener('DOMContentLoaded', () => {
            const contentItems = document.querySelectorAll('.content-item');
            contentItems.forEach(item => {
                item.addEventListener('mouseenter', () => {
                    item.style.transform = 'translateY(-5px)';
                    item.style.boxShadow = 'var(--shadow-xl)';
                });
                item.addEventListener('mouseleave', () => {
                    item.style.transform = 'translateY(0)';
                    item.style.boxShadow = 'var(--shadow-lg)';
                });
            });

            // Animation observer
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };

            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, observerOptions);

            const animatedElements = document.querySelectorAll('.slide-up, .fade-in');
            animatedElements.forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(30px)';
                el.style.transition = 'all 0.6s ease-out';
                observer.observe(el);
            });
        });
    </script>
</body>
</html>