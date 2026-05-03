/**
 * DGD Group - Navbar Loader
 * Injects navbar HTML into all pages
 */

const navbarHTML = `
<header class="navbar" id="main-navbar">
  <div class="navbar-inner">
    <a href="${getBasePath()}index.html" class="navbar-logo">
      <i data-lucide="hexagon"></i>
      <span>DGD Group</span>
    </a>
    <nav class="navbar-links">
      <a href="${getBasePath()}pages/boutique/index.html" class="nav-link">Boutique</a>
      <a href="${getBasePath()}pages/spa/index.html" class="nav-link">Spa</a>
      <a href="${getBasePath()}pages/restaurant/index.html" class="nav-link">Restaurant</a>
      <a href="${getBasePath()}pages/studio-enregistrement/index.html" class="nav-link">Studio</a>
      <a href="${getBasePath()}pages/cosmetiques/index.html" class="nav-link">Cosmétiques</a>
    </nav>
    <div class="navbar-actions">
      <a href="${getBasePath()}pages/boutique/cart.html" class="nav-btn" title="Panier">
        <i data-lucide="shopping-cart"></i>
        <span class="cart-badge" id="cart-count">0</span>
      </a>
      <a href="${getBasePath()}pages/login.html" class="nav-btn auth-btn" title="Mon Compte">
        <i data-lucide="user"></i>
      </a>
      <a href="${getBasePath()}pages/admin/dashboard.html" class="nav-btn admin-btn" title="Admin" style="display:none">
        <i data-lucide="settings"></i>
      </a>
    </div>
    <button class="navbar-toggle" onclick="toggleMobileNav()">
      <i data-lucide="menu"></i>
    </button>
  </div>
</header>
<div class="navbar-spacer"></div>

<!-- Mobile Menu Overlay -->
<div class="mobile-menu-overlay" id="mobile-menu-overlay" onclick="toggleMobileNav()"></div>

<!-- Mobile Menu -->
<div class="mobile-menu" id="mobile-menu">
  <div class="mobile-menu-header">
    <a href="${getBasePath()}index.html" class="mobile-menu-logo">DGD Group</a>
    <button class="mobile-menu-close" onclick="toggleMobileNav()">
      <i data-lucide="x"></i>
    </button>
  </div>
  <nav class="mobile-menu-nav">
    <a href="${getBasePath()}index.html" class="mobile-menu-link">
      <i data-lucide="home"></i> Accueil
    </a>
    <a href="${getBasePath()}pages/boutique/index.html" class="mobile-menu-link">
      <i data-lucide="shopping-bag"></i> Boutique
    </a>
    <a href="${getBasePath()}pages/spa/index.html" class="mobile-menu-link">
      <i data-lucide="sparkles"></i> Spa
    </a>
    <a href="${getBasePath()}pages/restaurant/index.html" class="mobile-menu-link">
      <i data-lucide="utensils-crossed"></i> Restaurant
    </a>
    <a href="${getBasePath()}pages/studio-enregistrement/index.html" class="mobile-menu-link">
      <i data-lucide="mic"></i> Studio
    </a>
    <a href="${getBasePath()}pages/cosmetiques/index.html" class="mobile-menu-link">
      <i data-lucide="flower-2"></i> Cosmétiques
    </a>
    <a href="${getBasePath()}pages/evenementiel/index.html" class="mobile-menu-link">
      <i data-lucide="party-popper"></i> Événementiel
    </a>
    <a href="${getBasePath()}pages/studio-photo/index.html" class="mobile-menu-link">
      <i data-lucide="camera"></i> Photo
    </a>
    <div class="mobile-menu-divider"></div>
    <a href="${getBasePath()}pages/compte.html" class="mobile-menu-link">
      <i data-lucide="user"></i> Mon Compte
    </a>
    <a href="${getBasePath()}pages/login.html" class="mobile-menu-link" id="mobile-login-link">
      <i data-lucide="log-in"></i> Connexion
    </a>
  </nav>
</div>
`;

function getBasePath() {
  // Detect if we're in pages/ subdirectory
  const path = window.location.pathname;
  if (path.includes('/pages/')) {
    const depth = path.split('/pages/')[0].split('/').length - 1;
    return depth > 0 ? '../'.repeat(depth) : '../../';
  }
  return './';
}

function injectNavbar() {
  const existingNavbar = document.querySelector('.navbar');
  if (existingNavbar) {
    existingNavbar.outerHTML = navbarHTML;
  } else {
    document.body.insertAdjacentHTML('afterbegin', navbarHTML);
  }
  
  // Re-init Lucide icons for new navbar
  if (typeof lucide !== 'undefined') {
    lucide.createIcons();
  }
  
  // Update auth UI
  if (typeof dgdAuth !== 'undefined') {
    dgdAuth.updateUI();
    if (dgdAuth.isAdmin) {
      const adminBtn = document.querySelector('.admin-btn');
      if (adminBtn) adminBtn.style.display = 'flex';
    }
  }
  
  // Update cart count
  if (typeof dgdCart !== 'undefined') {
    dgdCart.updateUI();
  }
}

function toggleMobileNav() {
  const menu = document.getElementById('mobile-menu');
  const overlay = document.getElementById('mobile-menu-overlay');
  const body = document.body;
  
  if (menu && overlay) {
    menu.classList.toggle('active');
    overlay.classList.toggle('active');
    body.classList.toggle('mobile-nav-open');
  }
}

// Inject on DOM ready
document.addEventListener('DOMContentLoaded', injectNavbar);
