<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - Alluring Decors</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/modern-ui.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <main>
        <!-- Hero Section -->
        <section class="contact-hero">
            <div class="container">
                <h1 class="fade-in">Get In Touch</h1>
                <p class="fade-in">We're here to help bring your vision to life. Reach out to us anytime.</p>
            </div>
        </section>

        <!-- Contact Cards -->
        <section class="contact-grid slide-up">
            <c:choose>
                <c:when test="${not empty contacts}">
                    <c:forEach var="contact" items="${contacts}" varStatus="status">
                        <c:if test="${status.index == 0}">
                            <div class="contact-card">
                                <div class="contact-icon">
                                    <i class="fas fa-phone"></i>
                                </div>
                                <h3>Call Us</h3>
                                <p><strong>${contact.phone}</strong></p>
                                <p>Mon - Fri: 8:00 AM - 6:00 PM<br>Sat: 9:00 AM - 4:00 PM</p>
                            </div>
                            
                            <div class="contact-card">
                                <div class="contact-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <h3>Email Us</h3>
                                <p><strong>${contact.email}</strong></p>
                                <p>We'll respond within 24 hours</p>
                            </div>
                            
                            <div class="contact-card">
                                <div class="contact-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <h3>Visit Us</h3>
                                <p><strong>${contact.address}</strong></p>
                                <p>Come see our showroom and portfolio</p>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="contact-card">
                        <div class="contact-icon">
                            <i class="fas fa-info-circle"></i>
                        </div>
                        <h3>Information</h3>
                        <p>Contact information is being updated. Please check back soon or use our feedback form.</p>
                        <a href="${pageContext.request.contextPath}/feedback" class="btn btn-primary" style="margin-top: 1rem;">Send Message</a>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>

        <!-- Additional Info Section -->
        <section class="values-row">
            <div>
                <i class="fas fa-award"></i>
                <h4>Expert team</h4>
                <p>Designers who stay with the project from the first plan through installation.</p>
            </div>
            <div>
                <i class="fas fa-clock"></i>
                <h4>A kept schedule</h4>
                <p>Drawings, orders, and site work are sequenced so the date you were given still holds.</p>
            </div>
            <div>
                <i class="fas fa-heart"></i>
                <h4>A room you can live in</h4>
                <p>The brief is yours. We edit it until the space feels settled, not staged.</p>
            </div>
        </section>
    </main>

    <jsp:include page="includes/footer.jsp" />

    <script>
        // Add animation classes when elements come into view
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

        document.addEventListener('DOMContentLoaded', () => {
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