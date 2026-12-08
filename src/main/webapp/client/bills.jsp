<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.model.User" %>
<%@ page import="com.alluringdecors.util.DatabaseUtil" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<Map<String, String>> bills = new ArrayList<>();
    String sql = "SELECT b.bill_number, b.total_amount, b.net_amount, b.is_paid, b.generated_at, b.notes, sr.request_code, sr.location " +
            "FROM bills b JOIN service_requests sr ON b.request_id = sr.request_id " +
            "WHERE sr.user_id = ? ORDER BY b.generated_at DESC";
    try (Connection conn = DatabaseUtil.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, user.getUserId());
        try (ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Map<String, String> row = new HashMap<>();
                row.put("number", rs.getString("bill_number"));
                row.put("code", rs.getString("request_code"));
                row.put("place", rs.getString("location"));
                row.put("total", rs.getBigDecimal("total_amount") != null ? rs.getBigDecimal("total_amount").toPlainString() : "0");
                row.put("net", rs.getBigDecimal("net_amount") != null ? rs.getBigDecimal("net_amount").toPlainString() : "");
                row.put("paid", rs.getBoolean("is_paid") ? "Paid" : "Open");
                Timestamp when = rs.getTimestamp("generated_at");
                row.put("when", when != null ? when.toLocalDateTime().toLocalDate().toString() : "");
                row.put("notes", rs.getString("notes") != null ? rs.getString("notes") : "");
                bills.add(row);
            }
        }
    } catch (SQLException ignored) {
        bills.clear();
    }
    request.setAttribute("bills", bills);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bills - Alluring Decors</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/includes/navbar.jsp" />
    <main>
        <section class="contact-hero">
            <p class="kicker">Account</p>
            <h1>Bills</h1>
            <p>Invoices raised against your requests.</p>
        </section>
        <section style="padding: 2rem 6% 4rem; max-width: 980px; margin: 0 auto;">
            <c:choose>
                <c:when test="${not empty bills}">
                    <div class="ledger">
                        <c:forEach var="bill" items="${bills}">
                            <article class="ledger-row">
                                <span class="ledger-no"><i class="fas fa-receipt"></i></span>
                                <span class="ledger-copy">
                                    <h4>${bill.number}</h4>
                                    <p>${bill.code} · ${bill.place}</p>
                                    <p class="meta">${bill.when}<c:if test="${not empty bill.notes}"> · ${bill.notes}</c:if></p>
                                </span>
                                <span class="ledger-place">KES ${bill.total}<br>${bill.paid}</span>
                            </article>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <article class="atelier-card" style="padding:2rem;">
                        <h4>No bills yet</h4>
                        <p>When the studio raises an invoice on one of your requests, it will be listed here.</p>
                    </article>
                </c:otherwise>
            </c:choose>
            <p style="margin-top:1.5rem;"><a class="btn" href="${pageContext.request.contextPath}/client/dashboard"><i class="fas fa-arrow-left"></i> Dashboard</a></p>
        </section>
    </main>
</body>
</html>
