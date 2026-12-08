// Dashboard JavaScript Functions

function filterRequests() {
    const filter = document.getElementById('statusFilter').value;
    const cards = document.querySelectorAll('.request-card');
    
    cards.forEach(card => {
        const status = card.dataset.status;
        if (filter === 'all' || status === filter) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
}

function viewRequest(requestId) {
    var base = window.studio ? window.studio.request : 'request.jsp?id=';
    window.location.href = base + requestId;
}

function editRequest(requestId) {
    window.location.href = (window.studio ? window.studio.edit : 'request-edit.jsp?id=') + requestId;
}

function cancelRequest(requestId) {
    if (!confirm('Cancel this request?')) return;
    var form = document.createElement('form');
    form.method = 'post';
    form.action = 'request-edit.jsp';
    form.innerHTML = '<input name="id" value="' + requestId + '"><input name="action" value="cancel">';
    document.body.appendChild(form);
    form.submit();
}

function openEditProfile() {
    window.location.href = window.studio ? window.studio.profile : 'profile.jsp';
}

function viewBilling() {
    window.location.href = window.studio ? window.studio.bills : 'bills.jsp';
}

function viewProjects() {
    window.location.href = window.studio ? window.studio.projects : '../projects.jsp';
}

function submitFeedback() {
    window.location.href = window.studio ? window.studio.feedback : '../feedback';
}

function viewFAQs() {
    window.location.href = window.studio ? window.studio.faq : '../faq';
}

function updateNotifications(notifications) {
    const container = document.querySelector('.notifications-list');
    if (notifications.length > 0) {
        container.innerHTML = notifications.map(notif => `
            <div class="notification-item">
                <div class="notification-icon">
                    <i class="fas fa-info-circle"></i>
                </div>
                <div class="notification-content">
                    <p>${notif.message}</p>
                    <small>${notif.createdAt}</small>
                </div>
            </div>
        `).join('');
    }
}