/**
 * DGD Group — Navigation Addon
 * Injects: Accueil pill + Services rollup dropdown into every per-service navbar
 * Handles centralized auth UI updates (replaces fragile per-page setTimeout)
 * Load AFTER supabase-client.js and auth.js on every page
 */

(function () {

  /* ─── Service registry ─────────────────────────────── */
  const SERVICES = [
    { path: 'pages/boutique/index.html',            icon: 'shopping-bag',    label: 'Boutique' },
    { path: 'pages/spa/index.html',                 icon: 'sparkles',        label: 'SPA & Beauté' },
    { path: 'pages/restaurant/index.html',          icon: 'utensils-crossed',label: 'Restaurant' },
    { path: 'pages/studio-enregistrement/index.html',icon: 'mic',           label: 'Studio Enr.' },
    { path: 'pages/cosmetiques/index.html',         icon: 'flower-2',        label: 'Cosmétiques' },
    { path: 'pages/evenementiel/index.html',        icon: 'party-popper',    label: 'Événementiel' },
    { path: 'pages/studio-photo/index.html',        icon: 'camera',          label: 'Studio Photo' },
  ];

  /* ─── Detect base path from logo link ─────────────── */
  function getBase() {
    const img = document.querySelector('header img[alt="DGD Group"]');
    if (img) {
      const a = img.closest('a');
      if (a) {
        const href = a.getAttribute('href') || '';
        return href.replace(/index\.html$/, '');
      }
    }
    return './';
  }

  /* ─── Detect if we're on the hub page ─────────────── */
  function isHubPage() {
    return !window.location.pathname.includes('/pages/');
  }

  /* ─── Detect dark navbar (restaurant, evenementiel) ── */
  function hasDarkNavbar() {
    const inner = document.querySelector('header > div');
    if (!inner) return false;
    const bg = (inner.getAttribute('style') || '').toLowerCase();
    return (
      bg.includes('rgba(44') ||   // restaurant brown
      bg.includes('rgba(26') ||   // evenementiel dark
      bg.includes('1a1a2e') ||
      bg.includes('2c1810')
    );
  }

  /* ─── Build services dropdown HTML ────────────────── */
  function buildServicesHTML(base, dark) {
    const cls = dark ? 'dgd-dark' : 'dgd-light';
    const links = SERVICES.map(s => `
      <a href="${base}${s.path}">
        <i data-lucide="${s.icon}"></i>${s.label}
      </a>`).join('');

    return `
    <div class="dgd-nav-addon" id="dgd-nav-addon">
      <a href="${base}index.html" class="dgd-nav-pill dgd-nav-home ${cls}" title="Retour à l'accueil DGD Group">
        <i data-lucide="home"></i>
        <span class="dgd-home-label">Accueil</span>
      </a>
      <div class="dgd-svc-wrap">
        <button
          class="dgd-nav-pill dgd-nav-svc-btn ${cls}"
          id="dgd-svc-btn"
          onclick="window._dgdToggleServices(event)"
          title="Tous les services DGD Group"
        >
          <i data-lucide="layout-grid"></i>
          <span class="dgd-svc-label">Services</span>
          <i data-lucide="chevron-down" class="dgd-chevron"></i>
        </button>
        <div class="dgd-svc-panel" id="dgd-svc-panel">
          <div class="dgd-svc-panel-title">DGD Group — Services</div>
          ${links}
          <div class="dgd-svc-panel-divider"></div>
          <a href="${base}index.html">
            <i data-lucide="hexagon"></i>Accueil principal
          </a>
        </div>
      </div>
    </div>`;
  }

  /* ─── Inject addon into navbar actions area ────────── */
  function injectAddon() {
    if (isHubPage()) return;

    const base = getBase();
    const dark = hasDarkNavbar();

    const actionsDiv = document.querySelector('header > div > div:last-child');
    if (!actionsDiv) return;

    const authBtn = actionsDiv.querySelector('#auth-btn');
    const html = buildServicesHTML(base, dark);

    if (authBtn) {
      authBtn.insertAdjacentHTML('beforebegin', html);
    } else {
      actionsDiv.insertAdjacentHTML('afterbegin', html);
    }

    if (typeof lucide !== 'undefined') lucide.createIcons();

    /* Close panel on outside click */
    document.addEventListener('click', function (e) {
      if (!e.target.closest('#dgd-svc-btn') && !e.target.closest('#dgd-svc-panel')) {
        _closeSvcPanel();
      }
    });
  }

  /* ─── Toggle dropdown ──────────────────────────────── */
  function _closeSvcPanel() {
    const panel = document.getElementById('dgd-svc-panel');
    const btn   = document.getElementById('dgd-svc-btn');
    if (panel) panel.classList.remove('open');
    if (btn)   btn.classList.remove('open');
  }

  window._dgdToggleServices = function (e) {
    e.stopPropagation();
    const panel = document.getElementById('dgd-svc-panel');
    const btn   = document.getElementById('dgd-svc-btn');
    if (!panel) return;
    const isOpen = panel.classList.contains('open');
    if (isOpen) {
      _closeSvcPanel();
    } else {
      panel.classList.add('open');
      btn.classList.add('open');
    }
  };

  /* ─── Centralized auth UI update ──────────────────── */
  function updateNavAuth() {
    const authBtn  = document.getElementById('auth-btn');
    const adminBtn = document.getElementById('admin-btn');
    if (!authBtn || typeof dgdAuth === 'undefined') return;

    const base = getBase();
    const dark = hasDarkNavbar();

    if (dgdAuth.isAuthenticated()) {
      const initials = dgdAuth.getInitials ? dgdAuth.getInitials() : '✓';
      authBtn.innerHTML = `<span style="font-size:0.72rem;font-weight:700;min-width:18px;text-align:center;letter-spacing:0">${initials}</span>`;
      authBtn.href  = base + 'pages/compte.html';
      authBtn.title = 'Mon Compte';
      authBtn.onclick = null;
      if (dark) {
        authBtn.style.background    = 'rgba(212,175,55,0.22)';
        authBtn.style.borderColor   = 'rgba(212,175,55,0.45)';
        authBtn.style.color         = '#D4AF37';
      } else {
        authBtn.style.background    = 'rgba(201,160,0,0.13)';
        authBtn.style.borderColor   = 'rgba(201,160,0,0.28)';
        authBtn.style.color         = '#B8960C';
      }
      if (adminBtn && dgdAuth.isAdmin) adminBtn.style.display = 'flex';

      /* Mobile menu logout link */
      const mobileLogin = document.getElementById('mobile-login');
      if (mobileLogin) {
        mobileLogin.innerHTML = '<i data-lucide="log-out"></i> Déconnexion';
        mobileLogin.onclick = function (ev) {
          ev.preventDefault();
          dgdAuth.signOut().then(function () { location.reload(); });
        };
      }
    } else {
      authBtn.innerHTML   = '<i data-lucide="user" style="width:18px;height:18px"></i>';
      authBtn.href        = base + 'pages/login.html';
      authBtn.title       = 'Connexion';
      authBtn.onclick     = null;
      authBtn.style.background  = '';
      authBtn.style.borderColor = '';
      authBtn.style.color       = '';
      if (adminBtn) adminBtn.style.display = 'none';
    }

    if (typeof lucide !== 'undefined') lucide.createIcons();
  }

  /* ─── Hook into Supabase auth state changes ────────── */
  function hookAuth() {
    /* Listen for the custom event dispatched by auth.js after init */
    window.addEventListener('dgdAuthReady', updateNavAuth);

    /* Also hook into Supabase live auth changes */
    function tryHook() {
      if (window.db) {
        window.db.auth.onAuthStateChange(function () {
          setTimeout(updateNavAuth, 80);
        });
      }
    }

    /* Fallback polling until db is ready */
    if (window.db) {
      tryHook();
    } else {
      const iv = setInterval(function () {
        if (window.db) { clearInterval(iv); tryHook(); }
      }, 100);
      setTimeout(function () { clearInterval(iv); }, 4000);
    }

    /* Final fallback: call after 600ms even if no event fired */
    setTimeout(updateNavAuth, 600);
  }

  /* ─── Init ─────────────────────────────────────────── */
  document.addEventListener('DOMContentLoaded', function () {
    injectAddon();
    hookAuth();
  });

})();
