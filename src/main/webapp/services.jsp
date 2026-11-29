<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.alluringdecors.bean.ServiceBean" %>
<%@ page import="com.alluringdecors.model.Service" %>
<%@ page import="java.util.List" %>
<%
    ServiceBean serviceBean = new ServiceBean();
    List<Service> allServices = serviceBean.getAllServices();
    request.setAttribute("services", allServices);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Services - Alluring Decors</title>
    <link href="https://fonts.googleapis.com/css2?family=Merriweather:ital,wght@0,300;0,400;0,700;0,900;1,300;1,400;1,700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/fontawesome-fix.css">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <jsp:include page="includes/navbar.jsp" />

    <main>
     

        <section class="services-domains" style="padding: 4rem 2rem;">
            <div class="container">
                <p class="kicker">Catalogue</p>
                <h3>Service domains</h3>
                
                <div class="search-container" style="margin: 1.5rem 0 2rem;">
                    <input type="text" id="domainSearch" class="studio-search" placeholder="Search domains" onkeyup="searchDomains()">
                </div>
                
                <div class="ledger">
                <c:forEach var="domain" items="${domains}" varStatus="status">
                    <article class="domain-section ledger-row">
                        <span class="ledger-no">0${status.index + 1}</span>
                        <div class="ledger-copy">
                            <h4>${domain.name}</h4>
                            <p class="domain-blurb">${domain.description}</p>
                        </div>
                        <button type="button" class="ledger-go" onclick="viewServices(${domain.domainId}, '${domain.name}')">
                            <i class="fas fa-arrow-right"></i> ${domain.serviceCount}
                        </button>
                    </article>
                </c:forEach>
                </div>
                <p style="margin-top: 1.75rem;">A project can draw on several domains. <a href="${pageContext.request.contextPath}/login.jsp">Sign in to review your requests.</a></p>
            </div>
        </section>
        
        <script>
            function viewServices(domainId, domainName) {
                window.location.href = '${pageContext.request.contextPath}/services/view-services?domainId=' + domainId + '&domainName=' + encodeURIComponent(domainName);
            }
            
            function searchDomains() {
                const searchTerm = document.getElementById('domainSearch').value.toLowerCase();
                const domainSections = document.querySelectorAll('.domain-section');
                
                domainSections.forEach(section => {
                    const domainName = section.querySelector('h4').textContent.toLowerCase();
                    const blurb = section.querySelector('.domain-blurb');
                    const domainDesc = blurb ? blurb.textContent.toLowerCase() : '';
                    
                    if (domainName.includes(searchTerm) || domainDesc.includes(searchTerm)) {
                        section.style.display = '';
                    } else {
                        section.style.display = 'none';
                    }
                });
            }
            
            // Fallback icon loader
            // document.addEventListener('DOMContentLoaded', function() {
            //     setTimeout(function() {
            //         const icons = document.querySelectorAll('.fas');
            //         icons.forEach(function(icon) {
            //             if (icon.offsetWidth === 0 || icon.offsetHeight === 0) {
            //                 if (icon.classList.contains('fa-home')) {
            //                     icon.innerHTML = '🏠';
            //                 } else if (icon.classList.contains('fa-list')) {
            //                     icon.innerHTML = '📋';
            //                 } else if (icon.classList.contains('fa-arrow-right')) {
            //                     icon.innerHTML = '→';
            //                 }
            //             }
            //         });
            //     }, 1000);
            // });
        </script>
        
        <style>
            #domainSearch:focus {
                border-color: var(--accent);
                box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.1);
            }
            
            /* Ensure FontAwesome icons display */
            .fas, .far, .fab, .fa {
                font-family: "Font Awesome 6 Free", "Font Awesome 5 Free", "FontAwesome" !important;
                font-weight: 900 !important;
                display: inline-block !important;
                font-style: normal !important;
                font-variant: normal !important;
                text-rendering: auto !important;
                -webkit-font-smoothing: antialiased !important;
            }
            
            /* Force icon display with content fallback */
            .fas.fa-home::before { content: "\f015" !important; }
            .fas.fa-list::before { content: "\f03a" !important; }
            .fas.fa-arrow-right::before { content: "\f061" !important; }
            
            /* Fallback if FontAwesome completely fails */
            /* .fas.fa-home:empty::after { content: "🏠" !important; }
            .fas.fa-list:empty::after { content: "📋" !important; }
            .fas.fa-arrow-right:empty::after { content: "→" !important; } */
        </style>
    </main>

    <jsp:include page="includes/footer.jsp" />
</body>
</html>