<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.UserBean" %>
<%@ page import="com.alluringdecors.model.User" %>
<%@ page import="com.alluringdecors.util.DatabaseUtil" %>
<%@ page import="java.sql.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String message = null;
    boolean saved = false;
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        String sql = (password != null && !password.trim().isEmpty())
                ? "UPDATE users SET full_name = ?, email = ?, phone = ?, address = ?, password = ? WHERE user_id = ?"
                : "UPDATE users SET full_name = ?, email = ?, phone = ?, address = ? WHERE user_id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, fullName);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, address);
            if (password != null && !password.trim().isEmpty()) {
                stmt.setString(5, password.trim());
                stmt.setInt(6, user.getUserId());
            } else {
                stmt.setInt(5, user.getUserId());
            }
            saved = stmt.executeUpdate() > 0;
            if (saved) {
                User fresh = new UserBean().getUserByUsername(user.getUsername());
                if (fresh != null) {
                    session.setAttribute("user", fresh);
                    user = fresh;
                }
                message = "Account saved.";
            }
        } catch (SQLException ex) {
            message = "That email is already in use.";
        }
    }
    request.setAttribute("account", user);
    request.setAttribute("message", message);
    request.setAttribute("saved", saved);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account - Alluring Decors</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/includes/navbar.jsp" />
    <main>
        <section class="contact-hero">
            <p class="kicker">Account</p>
            <h1>Your details</h1>
            <p>These are the name, phone, and address the studio uses on your requests.</p>
        </section>
        <section style="padding: 2rem 6% 4rem; max-width: 720px; margin: 0 auto;">
            <c:if test="${not empty message}">
                <p class="${saved ? 'success-message' : 'error-message'}">${message}</p>
            </c:if>
            <form class="auth-form" method="post" action="${pageContext.request.contextPath}/client/profile.jsp">
                <div class="form-group">
                    <label for="fullName">Full name</label>
                    <input id="fullName" name="fullName" required value="<c:out value='${account.fullName}'/>">
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input id="email" type="email" name="email" required value="<c:out value='${account.email}'/>">
                </div>
                <div class="form-group">
                    <label for="phone">Phone</label>
                    <input id="phone" name="phone" required value="<c:out value='${account.phone}'/>">
                </div>
                <div class="form-group">
                    <label for="address">Address</label>
                    <textarea id="address" name="address" rows="3" required><c:out value="${account.address}"/></textarea>
                </div>
                <div class="form-group">
                    <label for="password">New password</label>
                    <input id="password" type="password" name="password" autocomplete="new-password">
                </div>
                <button class="btn" type="submit">Save account</button>
            </form>
            <p style="margin-top:1.5rem;"><a class="btn btn-secondary" href="${pageContext.request.contextPath}/client/dashboard"><i class="fas fa-arrow-left"></i> Dashboard</a></p>
        </section>
    </main>
</body>
</html>
