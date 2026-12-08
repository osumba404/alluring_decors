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
        <section class="stage">
            <c:forEach var="hero" items="${heroes}" varStatus="status">
                <article class="stage-panel ${status.index == 0 ? 'active' : ''}">
                    <div class="stage-copy">
                        <span class="stage-index">0${status.index + 1}</span>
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
                    <div class="stage-photo" style="background-color: #1A1A1A;<c:if test='${hero.backgroundImage != null}'> background-image: url('${hero.backgroundImage}');</c:if>"></div>
                </article>
            </c:forEach>
            <c:if test="${fn:length(heroes) > 1}">
                <div class="stage-controls">
                    <button type="button" class="stage-btn" onclick="changeSlide(-1)" aria-label="Previous slide"><i class="fas fa-arrow-left"></i></button>
                    <span class="stage-count" id="stageCount">01</span>
                    <button type="button" class="stage-btn" onclick="changeSlide(1)" aria-label="Next slide"><i class="fas fa-arrow-right"></i></button>
                </div>
            </c:if>
        </section>

        <section class="services-preview">
            <p class="kicker">The practice</p>
            <h3>Service domains</h3>
            <div class="services-grid ledger">
                <c:forEach var="domain" items="${domains}" varStatus="status">
                    <c:if test="${status.index < 4}">
                        <a class="ledger-row" href="${pageContext.request.contextPath}/services/view-services?domainId=${domain.domainId}&domainName=${domain.name}">
                            <span class="ledger-no">0${status.index + 1}</span>
                            <span class="ledger-copy">
                                <h4>${domain.name}</h4>
                                <p>${domain.description}</p>
                            </span>
                            <span class="ledger-go"><i class="fas fa-arrow-right"></i> ${domain.serviceCount}</span>
                        </a>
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
            <div class="projects-grid ledger">
                <c:forEach var="project" items="${recentProjects}" varStatus="status">
                    <c:if test="${status.index < 3}">
                        <a class="ledger-row with-thumb" href="${pageContext.request.contextPath}/project.jsp?id=${project.projectId}">
                            <span class="ledger-thumb">
                                <c:if test="${not empty project.thumbnailUrl}">
                                    <img src="${project.thumbnailUrl}" alt="">
                                </c:if>
                                <c:if test="${empty project.thumbnailUrl}">
                                    <i class="fas fa-building"></i>
                                </c:if>
                            </span>
                            <span class="ledger-copy">
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                            </span>
                            <span class="ledger-place">
                                <c:if test="${not empty project.location}"><i class="fas fa-map-marker-alt"></i> ${project.location}</c:if>
                            </span>
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </section>
    </main>

    <jsp:include page="includes/footer.jsp" />

    <script>
        let currentSlideIndex = 0;
        const slides = document.querySelectorAll('.stage-panel');
        const counter = document.getElementById('stageCount');
        
        function showSlide(index) {
            slides.forEach(slide => slide.classList.remove('active'));
            if (slides[index]) {
                slides[index].classList.add('active');
            }
            if (counter) {
                var n = index + 1;
                counter.textContent = (n < 10 ? '0' : '') + n;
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
        
        if (slides.length > 1) {
            setInterval(function () { changeSlide(1); }, 6000);
        }
        
    </script>
</body>
</html>