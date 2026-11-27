<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${domainName} Services - Alluring Decors</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <jsp:include page="/includes/navbar.jsp" />

    <main style="padding: 2rem 5%; background: var(--bg); min-height: 80vh;">
        <div class="container" style="max-width: 1200px; margin: 0 auto;">
            <div style="text-align: center; margin-bottom: 3rem;">
                <h2 style="color: var(--primary); margin-bottom: 1rem;">${domainName} Services</h2>
                <p style="color: #666; font-size: 1.1rem;">${domain.description}</p>
            </div>
            
            <div class="search-container" style="text-align: center; margin-bottom: 3rem;">
                <input type="text" id="serviceSearch" placeholder="Search services..." 
                       style="padding: 1rem 1.5rem; width: 100%; max-width: 400px; border: 2px solid var(--border); border-radius: 25px; font-size: 1rem; outline: none;"
                       onkeyup="searchServices()">
            </div>
            
            <c:choose>
                <c:when test="${not empty services}">
                    <div class="services-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap: 2rem;">
                        <c:forEach var="service" items="${services}">
                            <article class="atelier-card service-card">
                                <div class="atelier-media">
                                    <c:if test="${not empty service.imageUrl}">
                                        <img src="${service.imageUrl}" alt="${service.name}">
                                    </c:if>
                                    <c:if test="${empty service.imageUrl}">
                                        <div class="atelier-placeholder"><i class="fas fa-tools"></i></div>
                                    </c:if>
                                </div>
                                <div class="atelier-body">
                                    <h4>${service.name}</h4>
                                    <p>${service.description}</p>
                                    <c:if test="${service.basePrice != null}">
                                        <p class="meta"><i class="fas fa-tag"></i> Base KES ${service.basePrice}</p>
                                    </c:if>
                                    <p class="meta"><i class="fas fa-calculator"></i> KES ${service.pricePerSqft} / ${service.unit}</p>
                                    <button class="btn" onclick="viewService(${service.serviceId})"><i class="fas fa-eye"></i> View service</button>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div style="text-align: center; padding: 3rem; color: #666;">
                        <i class="fas fa-search" style="font-size: 3rem; color: var(--accent); margin-bottom: 1rem;"></i>
                        <h3>No services available in this domain yet.</h3>
                        <p>Please check back later or contact us for custom solutions.</p>
                    </div>
                </c:otherwise>
            </c:choose>
            
            <div style="text-align: center; margin-top: 3rem;">
                <a href="${pageContext.request.contextPath}/services" 
                   style="background: transparent; border: 2px solid var(--primary); color: var(--primary); padding: 1rem 2rem; text-decoration: none; border-radius: 8px; font-weight: 600; transition: all 0.3s ease;">
                    <i class="fas fa-arrow-left"></i> Back to All Domains
                </a>
            </div>
        </div>
    </main>

    <script>
        function viewService(serviceId) {
            window.location.href = '${pageContext.request.contextPath}/services/view-service?serviceId=' + serviceId;
        }
        
        function searchServices() {
            const searchTerm = document.getElementById('serviceSearch').value.toLowerCase();
            const serviceCards = document.querySelectorAll('.service-card');
            
            serviceCards.forEach(card => {
                const serviceName = card.querySelector('h4').textContent.toLowerCase();
                const serviceDesc = card.querySelector('p').textContent.toLowerCase();
                
                if (serviceName.includes(searchTerm) || serviceDesc.includes(searchTerm)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }
    </script>
    
    <style>
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-medium);
            border-color: var(--accent);
        }
        
        .service-card button:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-medium);
        }
        
        #serviceSearch:focus {
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.1);
        }
        
        /* Ensure FontAwesome icons display */
        .fas, .far, .fab, .fa {
            font-family: "Font Awesome 6 Free", "Font Awesome 5 Free", "FontAwesome" !important;
            font-weight: 900 !important;
            display: inline-block !important;
            font-style: normal !important;
            margin-right: 0.5rem;
        }
    </style>
</body>
</html>