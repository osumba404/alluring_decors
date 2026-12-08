<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.model.User" %>
<%@ page import="com.alluringdecors.util.DatabaseUtil" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.sql.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String idParam = request.getParameter("id");
    int requestId = 0;
    try {
        requestId = Integer.parseInt(idParam);
    } catch (Exception ignored) {
        requestId = 0;
    }
    String message = null;
    boolean saved = false;
    if ("POST".equalsIgnoreCase(request.getMethod()) && requestId > 0) {
        String action = request.getParameter("action");
        try (Connection conn = DatabaseUtil.getConnection()) {
            if ("cancel".equals(action)) {
                try (PreparedStatement stmt = conn.prepareStatement(
                        "UPDATE service_requests SET cancelled = 1, cancelled_at = NOW(), cancelled_reason = ? WHERE request_id = ? AND user_id = ? AND status_id = 1 AND cancelled = 0")) {
                    stmt.setString(1, "Cancelled by the client");
                    stmt.setInt(2, requestId);
                    stmt.setInt(3, user.getUserId());
                    saved = stmt.executeUpdate() > 0;
                }
                if (saved) {
                    response.sendRedirect(request.getContextPath() + "/client/dashboard");
                    return;
                }
                message = "This request can no longer be cancelled.";
            } else {
                BigDecimal area = new BigDecimal(request.getParameter("area"));
                try (PreparedStatement stmt = conn.prepareStatement(
                        "UPDATE service_requests SET location = ?, area_sqft = ?, description = ? WHERE request_id = ? AND user_id = ? AND status_id = 1 AND cancelled = 0")) {
                    stmt.setString(1, request.getParameter("location"));
                    stmt.setBigDecimal(2, area);
                    stmt.setString(3, request.getParameter("description"));
                    stmt.setInt(4, requestId);
                    stmt.setInt(5, user.getUserId());
                    saved = stmt.executeUpdate() > 0;
                }
                if (saved) {
                    response.sendRedirect(request.getContextPath() + "/client/request.jsp?id=" + requestId);
                    return;
                }
                message = "This brief can no longer be edited.";
            }
        } catch (Exception ex) {
            message = "The brief could not be saved. Check the area and try again.";
        }
    }
    String location = "";
    String area = "";
    String description = "";
    String code = "";
    boolean editable = false;
    if (requestId > 0) {
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(
                     "SELECT request_code, location, area_sqft, description, status_id, cancelled FROM service_requests WHERE request_id = ? AND user_id = ?")) {
            stmt.setInt(1, requestId);
            stmt.setInt(2, user.getUserId());
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    code = rs.getString("request_code");
                    location = rs.getString("location");
                    area = rs.getBigDecimal("area_sqft") != null ? rs.getBigDecimal("area_sqft").toPlainString() : "";
                    description = rs.getString("description");
                    editable = rs.getInt("status_id") == 1 && !rs.getBoolean("cancelled");
                }
            }
        } catch (SQLException ignored) {
            editable = false;
        }
    }
    request.setAttribute("code", code);
    request.setAttribute("location", location);
    request.setAttribute("area", area);
    request.setAttribute("description", description);
    request.setAttribute("editable", editable);
    request.setAttribute("message", message);
    request.setAttribute("requestId", requestId);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit brief - Alluring Decors</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/includes/navbar.jsp" />
    <main>
        <section class="contact-hero">
            <p class="kicker">${code}</p>
            <h1>Edit brief</h1>
            <p>You can change a request only while it is still marked received.</p>
        </section>
        <section style="padding: 2rem 6% 4rem; max-width: 720px; margin: 0 auto;">
            <c:if test="${not empty message}">
                <p class="error-message">${message}</p>
            </c:if>
            <c:choose>
                <c:when test="${editable}">
                    <form class="auth-form" method="post" action="${pageContext.request.contextPath}/client/request-edit.jsp">
                        <input type="hidden" name="id" value="${requestId}">
                        <div class="form-group">
                            <label for="location">Place</label>
                            <input id="location" name="location" required value="<c:out value='${location}'/>">
                        </div>
                        <div class="form-group">
                            <label for="area">Area in square feet</label>
                            <input id="area" name="area" required value="<c:out value='${area}'/>">
                        </div>
                        <div class="form-group">
                            <label for="description">Brief</label>
                            <textarea id="description" name="description" rows="5" required><c:out value="${description}"/></textarea>
                        </div>
                        <button class="btn" type="submit">Save brief</button>
                    </form>
                    <form method="post" action="${pageContext.request.contextPath}/client/request-edit.jsp" style="margin-top:1rem;" onsubmit="return confirm('Cancel this request?');">
                        <input type="hidden" name="id" value="${requestId}">
                        <input type="hidden" name="action" value="cancel">
                        <button class="btn btn-secondary" type="submit">Cancel request</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <p>This request is not open for changes.</p>
                </c:otherwise>
            </c:choose>
            <p style="margin-top:1.5rem;"><a class="btn" href="${pageContext.request.contextPath}/client/dashboard"><i class="fas fa-arrow-left"></i> Dashboard</a></p>
        </section>
    </main>
</body>
</html>
