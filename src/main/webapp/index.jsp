<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Alluring Decors - Transforming Spaces, Creating Dreams</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/modern-ui.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <main>
        <section class="hero-carousel">
            <c:forEach var="hero" items="${heroes}" varStatus="status">
                <div class="hero-slide ${status.index == 0 ? 'active' : ''}" style="background-color: #111111;<c:if test='${hero.backgroundImage != null}'> background-image: url('${hero.backgroundImage}');</c:if>">
                    <div class="hero-content">
                        <c:if test="${hero.subtitle != null}">
                            <span class="hero-subtitle">${hero.subtitle}</span>
                        </c:if>
                        <h2 class="hero-title">${hero.title}</h2>
                        <p class="hero-text">${hero.bodyText}</p>
                        <div class="hero-buttons">
                            <c:if test="${hero.primaryButton != null}">
                                <a href="${hero.primaryButtonLink}" class="btn btn-primary">${hero.primaryButton}</a>
                            </c:if>
                            <c:if test="${hero.secondaryButton != null}">
                                <a href="${hero.secondaryButtonLink}" class="btn btn-secondary">${hero.secondaryButton}</a>
                            </c:if>
                        </div>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${fn:length(heroes) > 1}">
                <button class="carousel-btn prev" onclick="changeSlide(-1)" aria-label="Previous slide"><i class="fas fa-chevron-left"></i></button>
                <button class="carousel-btn next" onclick="changeSlide(1)" aria-label="Next slide"><i class="fas fa-chevron-right"></i></button>
                <div class="carousel-dots">
                    <c:forEach var="hero" items="${heroes}" varStatus="status">
                        <span class="dot ${status.index == 0 ? 'active' : ''}" onclick="currentSlide(${status.index + 1})"></span>
                    </c:forEach>
                </div>
            </c:if>
        </section>

        <section class="services-preview">
            <p class="kicker">The practice</p>
            <h3>Service domains</h3>
            <div class="services-grid">
                <c:forEach var="domain" items="${domains}" varStatus="status">
                    <c:if test="${status.index < 4}">
                        <article class="atelier-card" onclick="window.location.href='${pageContext.request.contextPath}/services/view-services?domainId=${domain.domainId}&domainName=${domain.name}'">
                            <div class="atelier-media">
                                <c:if test="${not empty domain.iconUrl}">
                                    <img src="${domain.iconUrl}" alt="${domain.name}">
                                </c:if>
                                <c:if test="${empty domain.iconUrl}">
                                    <div class="atelier-placeholder"><i class="fas fa-home"></i></div>
                                </c:if>
                            </div>
                            <div class="atelier-body">
                                <p class="kicker"><i class="fas fa-list"></i> ${domain.serviceCount} services</p>
                                <h4>${domain.name}</h4>
                                <p>${domain.description}</p>
                                <span class="text-link"><i class="fas fa-arrow-right"></i> Explore</span>
                            </div>
                        </article>
                    </c:if>
                </c:forEach>
            </div>
            <div style="margin-top: 2rem;">
                <a href="${pageContext.request.contextPath}/services" class="btn"><i class="fas fa-th-large"></i> View all services</a>
            </div>
        </section>

        <section class="projects-preview">
            <p class="kicker">Selected work</p>
            <h3>Recent projects</h3>
            <div class="projects-grid">
                <c:forEach var="project" items="${recentProjects}" varStatus="status">
                    <c:if test="${status.index < 3}">
                        <article class="atelier-card">
                            <div class="atelier-media">
                                <c:if test="${not empty project.thumbnailUrl}">
                                    <img src="${project.thumbnailUrl}" alt="${project.title}">
                                </c:if>
                                <c:if test="${empty project.thumbnailUrl}">
                                    <div class="atelier-placeholder"><i class="fas fa-building"></i></div>
                                </c:if>
                            </div>
                            <div class="atelier-body">
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <c:if test="${not empty project.location}">
                                    <p class="meta"><i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                                </c:if>
                            </div>
                        </article>
                    </c:if>
                </c:forEach>
            </div>
        </section>
    </main>

    <jsp:include page="includes/footer.jsp" />

    <script>
        let currentSlideIndex = 0;
        const slides = document.querySelectorAll('.hero-slide');
        const dots = document.querySelectorAll('.dot');
        
        function showSlide(index) {
            slides.forEach(slide => slide.classList.remove('active'));
            dots.forEach(dot => dot.classList.remove('active'));
            
            if (slides[index]) {
                slides[index].classList.add('active');
                if (dots[index]) dots[index].classList.add('active');
            }
        }
        
        function changeSlide(direction) {
            currentSlideIndex += direction;
            if (currentSlideIndex >= slides.length) currentSlideIndex = 0;
            if (currentSlideIndex < 0) currentSlideIndex = slides.length - 1;
            showSlide(currentSlideIndex);
        }
        
        function currentSlide(index) {
            currentSlideIndex = index - 1;
            showSlide(currentSlideIndex);
        }
        
        // Auto-advance carousel
        setInterval(() => {
            changeSlide(1);
        }, 4000);
        
    </script>
</body>
</html>