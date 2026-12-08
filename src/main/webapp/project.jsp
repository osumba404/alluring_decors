<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ProjectBean" %>
<%@ page import="com.alluringdecors.model.Project" %>
<%
    Project project = null;
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            project = new ProjectBean().getProjectById(Integer.parseInt(idParam));
        } catch (NumberFormatException ignored) {
            project = null;
        }
    }
    request.setAttribute("project", project);
    String categoryLabel = "Project";
    if (project != null && project.getCategory() != null) {
        if ("ongoing".equals(project.getCategory())) categoryLabel = "In progress";
        else if ("accomplished".equals(project.getCategory())) categoryLabel = "Completed";
        else if ("upcoming".equals(project.getCategory())) categoryLabel = "Ahead";
    }
    request.setAttribute("categoryLabel", categoryLabel);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${project != null ? project.title : 'Project'}"/> - Alluring Decors</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />
    <main>
        <c:choose>
            <c:when test="${project != null}">
                <section class="contact-hero">
                    <p class="kicker">${categoryLabel}</p>
                    <h1>${project.title}</h1>
                    <p>${project.shortDescription}</p>
                </section>
                <section style="padding: 2rem 6% 4rem; max-width: 1100px; margin: 0 auto;">
                    <article class="atelier-card">
                        <c:choose>
                            <c:when test="${not empty project.thumbnailUrl}">
                                <img src="${project.thumbnailUrl}" alt="" style="width:100%; height:420px; object-fit:cover; display:block;">
                            </c:when>
                            <c:otherwise>
                                <div class="atelier-placeholder"><i class="fas fa-building"></i></div>
                            </c:otherwise>
                        </c:choose>
                        <div style="padding: 1.8rem 1.6rem 2rem;">
                            <p style="line-height:1.8;">${project.fullDescription != null ? project.fullDescription : project.shortDescription}</p>
                            <div class="ledger" style="margin-top:1.5rem;">
                                <div class="ledger-row">
                                    <span class="ledger-no"><i class="fas fa-user"></i></span>
                                    <span class="ledger-copy"><h4>Client</h4><p>${project.clientName}</p></span>
                                </div>
                                <div class="ledger-row">
                                    <span class="ledger-no"><i class="fas fa-map-marker-alt"></i></span>
                                    <span class="ledger-copy"><h4>Place</h4><p>${project.location}</p></span>
                                </div>
                                <div class="ledger-row">
                                    <span class="ledger-no"><i class="fas fa-calendar"></i></span>
                                    <span class="ledger-copy">
                                        <h4>Dates</h4>
                                        <p>
                                            <c:if test="${project.startDate != null}">From ${project.startDate}</c:if>
                                            <c:if test="${project.endDate != null}"> to ${project.endDate}</c:if>
                                            <c:if test="${project.startDate == null && project.endDate == null}">Dates still to be set</c:if>
                                        </p>
                                    </span>
                                </div>
                            </div>
                            <p style="margin-top:1.6rem; display:flex; gap:0.75rem; flex-wrap:wrap;">
                                <a class="btn" href="${pageContext.request.contextPath}/projects.jsp"><i class="fas fa-arrow-left"></i> All projects</a>
                                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/contact"><i class="fas fa-envelope"></i> Ask about a room like this</a>
                            </p>
                        </div>
                    </article>
                </section>
            </c:when>
            <c:otherwise>
                <section class="contact-hero">
                    <h1>Project not found</h1>
                    <p>That project is not in the studio archive.</p>
                </section>
                <section style="padding: 2rem 6% 4rem;">
                    <a class="btn" href="${pageContext.request.contextPath}/projects.jsp"><i class="fas fa-arrow-left"></i> All projects</a>
                </section>
            </c:otherwise>
        </c:choose>
    </main>
    <jsp:include page="includes/footer.jsp" />
</body>
</html>
