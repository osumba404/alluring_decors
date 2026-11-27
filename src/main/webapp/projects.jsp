<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ProjectBean" %>
<%@ page import="com.alluringdecors.model.Project" %>
<%@ page import="java.util.List" %>
<%
    ProjectBean projectBean = new ProjectBean();
    List<Project> ongoingProjects = projectBean.getProjectsByCategory("ongoing");
    List<Project> accomplishedProjects = projectBean.getProjectsByCategory("accomplished");
    request.setAttribute("ongoingProjects", ongoingProjects);
    request.setAttribute("accomplishedProjects", accomplishedProjects);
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
        <section style="padding: 2rem 5%; max-width: 1200px; margin: 0 auto;">
            <div style="display: flex; justify-content: center; gap: 1rem; flex-wrap: wrap; margin-bottom: 3rem;">
                <button class="filter-btn active" onclick="filterProjects('all')" style="padding: 0.75rem 1.5rem; border: 2px solid var(--primary); background: var(--primary); color: white; border-radius: 25px; cursor: pointer; font-weight: 600; transition: all var(--transition-normal);">
                    All Projects
                </button>
                <button class="filter-btn" onclick="filterProjects('ongoing')" style="padding: 0.75rem 1.5rem; border: 2px solid var(--border); background: white; color: var(--text); border-radius: 25px; cursor: pointer; font-weight: 600; transition: all var(--transition-normal);">
                    Ongoing
                </button>
                <button class="filter-btn" onclick="filterProjects('accomplished')" style="padding: 0.75rem 1.5rem; border: 2px solid var(--border); background: white; color: var(--text); border-radius: 25px; cursor: pointer; font-weight: 600; transition: all var(--transition-normal);">
                    Completed
                </button>
            </div>
        </section>

        <!-- Ongoing Projects -->
        <section class="project-section" data-category="ongoing" style="padding: 2rem 5%; max-width: 1200px; margin: 0 auto;">
            <p class="kicker"><i class="fas fa-hammer"></i> In the studio</p>
            <h2>Ongoing projects</h2>
            
            <c:choose>
                <c:when test="${not empty ongoingProjects}">
                    <div class="portfolio-grid">
                    <c:forEach var="project" items="${ongoingProjects}">
                        <article class="atelier-card">
                            <div class="atelier-media">
                                <c:choose>
                                    <c:when test="${project.thumbnailUrl != null && !empty project.thumbnailUrl}">
                                        <img src="${project.thumbnailUrl}" alt="${project.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="atelier-placeholder"><i class="fas fa-building"></i></div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="atelier-body">
                                <p class="kicker"><i class="fas fa-clock"></i> In progress</p>
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <p class="meta"><i class="fas fa-user"></i> ${project.clientName}</p>
                                <p class="meta"><i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                                <c:if test="${project.startDate != null}">
                                    <p class="meta"><i class="fas fa-calendar"></i> ${project.startDate}</p>
                                </c:if>
                                <button class="btn" onclick="viewProjectDetails(${project.projectId})">More details</button>
                            </div>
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
                    <div class="portfolio-grid">
                    <c:forEach var="project" items="${accomplishedProjects}">
                        <article class="atelier-card">
                            <div class="atelier-media">
                                <c:choose>
                                    <c:when test="${project.thumbnailUrl != null && !empty project.thumbnailUrl}">
                                        <img src="${project.thumbnailUrl}" alt="${project.title}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="atelier-placeholder"><i class="fas fa-building"></i></div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="atelier-body">
                                <p class="kicker"><i class="fas fa-check"></i> Completed</p>
                                <h4>${project.title}</h4>
                                <p>${project.shortDescription}</p>
                                <p class="meta"><i class="fas fa-user"></i> ${project.clientName}</p>
                                <p class="meta"><i class="fas fa-map-marker-alt"></i> ${project.location}</p>
                                <c:if test="${project.startDate != null}">
                                    <p class="meta"><i class="fas fa-calendar"></i> ${project.startDate}</p>
                                </c:if>
                                <button class="btn" onclick="viewProjectDetails(${project.projectId})">More details</button>
                            </div>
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
        function filterProjects(category) {
            const sections = document.querySelectorAll('.project-section');
            const buttons = document.querySelectorAll('.filter-btn');
            
            // Update button states
            buttons.forEach(btn => {
                btn.style.background = 'white';
                btn.style.color = 'var(--text)';
                btn.style.borderColor = 'var(--border)';
                btn.classList.remove('active');
            });
            
            event.target.style.background = 'var(--primary)';
            event.target.style.color = 'white';
            event.target.style.borderColor = 'var(--primary)';
            event.target.classList.add('active');
            
            // Show/hide sections
            sections.forEach(section => {
                if (category === 'all' || section.dataset.category === category) {
                    section.style.display = 'block';
                } else {
                    section.style.display = 'none';
                }
            });
        }
        
        // View project details
        function viewProjectDetails(projectId) {
            // For now, just show an alert. In a real app, this would navigate to a detail page
            alert('Project details functionality coming soon!');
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