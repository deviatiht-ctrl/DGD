/**
 * DGD Group - Navbar Module
 * Detects current service page, sets appropriate classes
 */

const serviceClasses = {
  'boutique': 'service-boutique',
  'spa': 'service-spa',
  'restaurant': 'service-restaurant',
  'studio-enregistrement': 'service-studio-enr',
  'cosmetiques': 'service-cosmetiques',
  'evenementiel': 'service-evenementiel',
  'studio-photo': 'service-studio-photo'
};

function detectService() {
  const path = window.location.pathname;
  for (const [service, cls] of Object.entries(serviceClasses)) {
    if (path.includes(service)) return service;
  }
  return 'hub';
}

function initNavbar() {
  const service = detectService();
  const bodyClass = serviceClasses[service] || 'navbar-hub';
  document.body.classList.add(bodyClass);
  
  // Show admin button if admin
  if (document.body.classList.contains('is-admin')) {
    const adminBtn = document.querySelector('.admin-btn');
    if (adminBtn) adminBtn.style.display = 'flex';
  }
}

document.addEventListener('DOMContentLoaded', initNavbar);
