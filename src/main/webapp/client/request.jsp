<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ServiceRequestBean" %>
<%@ page import="com.alluringdecors.model.ServiceRequest" %>
<%@ page import="com.alluringdecors.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    ServiceRequest item = null;
    String idParam = request.getParameter("id");
    if (idParam != null) {
        try {
            item = new ServiceRequestBean().getServiceRequestById(Integer.parseInt(idParam));
        } catch (NumberFormatException ignored) {
            item = null;
        }
    }
    if (item != null && item.getUserId() != user.getUserId() && !"admin".equals(user.getRole())) {
        item = null;
    }
    request.setAttribute("item", item);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Request <c:out value="${item != null ? item.requestCode : ''}"/> - Alluring Decors</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/includes/navbar.jsp" />
    <main>
        <c:choose>
            <c:when test="${item != null}">
                <section class="contact-hero">
                    <p class="kicker">${item.requestCode}</p>
                    <h1>${item.statusName}</h1>
                    <p>${item.location}</p>
                </section>
                <section style="padding: 2rem 6% 4rem; max-width: 900px; margin: 0 auto;">
                    <article class="atelier-card" style="padding: 1.8rem;">
                        <div class="ledger">
                            <div class="ledger-row">
                                <span class="ledger-no"><i class="fas fa-ruler-combined"></i></span>
                                <span class="ledger-copy"><h4>Area</h4><p>${item.areaSqft} sq ft</p></span>
                            </div>
                            <div class="ledger-row">
                                <span class="ledger-no"><i class="fas fa-calendar"></i></span>
                                <span class="ledger-copy"><h4>Requested</h4><p>${item.requestedAt}</p></span>
                            </div>
                            <div class="ledger-row">
                                <span class="ledger-no"><i class="fas fa-align-left"></i></span>
                                <span class="ledger-copy"><h4>Brief</h4><p>${item.description}</p></span>
                            </div>
                            <c:if test="${not empty item.remarks}">
                                <div class="ledger-row">
                                    <span class="ledger-no"><i class="fas fa-comment"></i></span>
                                    <span class="ledger-copy"><h4>Studio notes</h4><p>${item.remarks}</p></span>
                                </div>
                            </c:if>
                        </div>
                        <p style="margin-top:1.6rem; display:flex; gap:0.75rem; flex-wrap:wrap;">
                            <a class="btn" href="${pageContext.request.contextPath}/client/dashboard"><i class="fas fa-arrow-left"></i> Dashboard</a>
                            <c:if test="${item.statusId == 1 && !item.cancelled}">
                                <a class="btn btn-secondary" href="${pageContext.request.contextPath}/client/request-edit.jsp?id=${item.requestId}"><i class="fas fa-pen"></i> Edit brief</a>
                            </c:if>
                        </p>
                    </article>
                </section>
            </c:when>
            <c:otherwise>
                <section class="contact-hero">
                    <h1>Request not found</h1>
                    <p>That request is not on this account.</p>
                </section>
                <section style="padding: 2rem 6% 4rem;">
                    <a class="btn" href="${pageContext.request.contextPath}/client/dashboard"><i class="fas fa-arrow-left"></i> Dashboard</a>
                </section>
            </c:otherwise>
        </c:choose>
    </main>
</body>
</html>
