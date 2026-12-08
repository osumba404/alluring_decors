<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ProjectBean" %>
<%@ page import="com.alluringdecors.model.Project" %>
<%@ page import="java.util.List" %>
<%
    ProjectBean projectBean = new ProjectBean();
    List<Project> ongoingProjects = projectBean.getProjectsByCategory("ongoing");
    List<Project> accomplishedProjects = projectBean.getProjectsByCategory("accomplished");
    List<Project> upcomingProjects = projectBean.getProjectsByCategory("upcoming");
    request.setAttribute("ongoingProjects", ongoingProjects);
    request.setAttribute("accomplishedProjects", accomplishedProjects);
    request.setAttribute("upcomingProjects", upcomingProjects);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Projects - Alluring Decors</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/modern-ui.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <main>
        <!-- Hero Section -->
        <section class="contact-hero">
            <div class="container">
                <h1 class="fade-in">Our Projects</h1>
                <p class="fade-in">Discover our portfolio of stunning interior and exterior transformations</p>
            </div>
        </section>

        <!-- Project Filters -->
        <div class="filter-bar">
            <button type="button" class="filter-btn active" onclick="filterProjects('all', this)">All</button>
            <button type="button" class="filter-btn" onclick="filterProjects('upcoming', this)">Ahead</button>
            <button type="button" class="filter-btn" onclick="filterProjects('ongoing', this)">Ongoing</button>
            <button type="button" class="filter-btn" onclick="filterProjects('accomplished', this)">Completed</button>
        </div>

        <section class="project-section" data-category="upcoming" style="padding: 2rem 5%; max-width: 1200px; margin: 0 auto;">
            <p class="kicker"><i class="fas fa-hourglass-half"></i> Ahead</p>
            <h2>Upcoming projects</h2>
            <c:choose>
                <c:when test="${not empty upcomingProjects}">
                    <div class="portfolio-grid ledger">
                    <c:forEach var="project" items="${upcomingProjects}">
                        <article class="ledger-row with-thumb">
                            <span class="ledger-thumb">
                                <c:choose>
                                    <c:when test="${project.thumbnailUrl != null && !empty project.thumbnailUrl}">
                                        <img src="${project.thumbnailUrl}" alt="">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-building"></i>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                            <div class="ledger-copy">
                                <p class="kicker"><i class="fas fa-hourglass-half"></i> Ahead</p>
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <p class="meta"><i class="fas fa-user"></i> ${project.clientName} <i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                            </div>
                            <a class="ledger-go" href="${pageContext.request.contextPath}/project.jsp?id=${project.projectId}">Details</a>
                        </article>
                    </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <article class="atelier-card" style="padding: 2.5rem;">
                        <h4>Nothing scheduled ahead</h4>
                        <p>Work that has not started yet will be listed here.</p>
                    </article>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- Ongoing Projects -->
        <section class="project-section" data-category="ongoing" style="padding: 2rem 5%; max-width: 1200px; margin: 0 auto;">
            <p class="kicker"><i class="fas fa-hammer"></i> In the studio</p>
            <h2>Ongoing projects</h2>
            
            <c:choose>
                <c:when test="${not empty ongoingProjects}">
                    <div class="portfolio-grid ledger">
                    <c:forEach var="project" items="${ongoingProjects}" varStatus="status">
                        <article class="ledger-row with-thumb">
                            <span class="ledger-thumb">
                                <c:choose>
                                    <c:when test="${project.thumbnailUrl != null && !empty project.thumbnailUrl}">
                                        <img src="${project.thumbnailUrl}" alt="">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-building"></i>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                            <div class="ledger-copy">
                                <p class="kicker"><i class="fas fa-clock"></i> In progress</p>
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <p class="meta"><i class="fas fa-user"></i> ${project.clientName} <i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                            </div>
                            <a class="ledger-go" href="${pageContext.request.contextPath}/project.jsp?id=${project.projectId}">Details</a>
                        </article>
                    </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <article class="atelier-card" style="padding: 2.5rem;">
                        <i class="fas fa-tools" style="color: #D4AF37; font-size: 1.6rem;"></i>
                        <h4>No ongoing projects</h4>
                        <p>Nothing is in progress right now. The completed archive is below.</p>
                    </article>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- Accomplished Projects -->
        <section class="project-section" data-category="accomplished" style="padding: 2rem 5%; max-width: 1200px; margin: 2rem auto;">
            <p class="kicker"><i class="fas fa-check-circle"></i> Archive</p>
            <h2>Completed projects</h2>
            
            <c:choose>
                <c:when test="${not empty accomplishedProjects}">
                    <div class="portfolio-grid ledger">
                    <c:forEach var="project" items="${accomplishedProjects}">
                        <article class="ledger-row with-thumb">
                            <span class="ledger-thumb">
                                <c:choose>
                                    <c:when test="${project.thumbnailUrl != null && !empty project.thumbnailUrl}">
                                        <img src="${project.thumbnailUrl}" alt="">
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-building"></i>
                                    </c:otherwise>
                                </c:choose>
                            </span>
                            <div class="ledger-copy">
                                <p class="kicker"><i class="fas fa-check"></i> Completed</p>
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <p class="meta"><i class="fas fa-user"></i> ${project.clientName} <i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                            </div>
                            <a class="ledger-go" href="${pageContext.request.contextPath}/project.jsp?id=${project.projectId}">Details</a>
                        </article>
                    </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <article class="atelier-card" style="padding: 2.5rem;">
                        <i class="fas fa-check-circle" style="color: #D4AF37; font-size: 1.6rem;"></i>
                        <h4>No completed projects yet</h4>
                        <p>Finished work will be collected here.</p>
                    </article>
                </c:otherwise>
            </c:choose>
        </section>
    </main>

    <jsp:include page="includes/footer.jsp" />

    <script>
        // Filter functionality
        function filterProjects(category, button) {
            const sections = document.querySelectorAll('.project-section');
            const buttons = document.querySelectorAll('.filter-btn');
            
            buttons.forEach(btn => btn.classList.remove('active'));
            if (button) button.classList.add('active');
            
            // Show/hide sections
            sections.forEach(section => {
                if (category === 'all' || section.dataset.category === category) {
                    section.style.display = 'block';
                } else {
                    section.style.display = 'none';
                }
            });
        }
        
        // Add hover effects to project cards
        document.addEventListener('DOMContentLoaded', () => {
            const projectCards = document.querySelectorAll('.project-card');
            projectCards.forEach(card => {
                card.addEventListener('mouseenter', () => {
                    card.style.transform = 'translateY(-8px)';
                    card.style.boxShadow = 'var(--shadow-xl)';
                    const img = card.querySelector('img');
                    if (img) {
                        img.style.transform = 'scale(1.05)';
                    }
                });
                
                card.addEventListener('mouseleave', () => {
                    card.style.transform = 'translateY(0)';
                    card.style.boxShadow = 'var(--shadow-md)';
                    const img = card.querySelector('img');
                    if (img) {
                        img.style.transform = 'scale(1)';
                    }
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