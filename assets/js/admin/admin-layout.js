/**
 * DGD Admin – Shared sidebar injector + auth guard
 * Include this on every admin sub-page.
 */
(function () {
  'use strict';

  const _path = window.location.pathname;
  const _inSubDir = _path.includes('/admin/') && _path.split('/admin/')[1].includes('/');
  const _adm  = _inSubDir ? '../'      : '';         // → /pages/admin/
  const _root = _inSubDir ? '../../../' : '../../';  // → project root

  function _active(seg) {
    return _path.includes(seg) ? ' active' : '';
  }

  function _buildSidebar() {
    return `
<aside class="admin-sidebar" id="admin-sidebar">
  <div class="admin-sidebar-header">
    <a href="${_root}index.html" class="admin-logo">
      <img src="${_root}assets/DGDLOGO.png" alt="DGD" style="height:26px;width:auto;filter:brightness(0) invert(1);">
      <span>Admin DGD</span>
    </a>
    <button onclick="document.getElementById('admin-sidebar').classList.remove('open');document.getElementById('admin-sb-overlay').style.display='none'" style="display:none;background:none;border:none;color:#888;cursor:pointer;padding:4px;" id="admin-sb-close"><i data-lucide="x" style="width:18px;height:18px;"></i></button>
  </div>
  <nav class="admin-sidebar-nav">
    <div class="admin-nav-section">
      <div class="admin-nav-title">Vue d'ensemble</div>
      <a href="${_adm}dashboard.html" class="admin-nav-link${_active('/admin/dashboard')}"><i data-lucide="layout-dashboard"></i> Dashboard</a>
    </div>
    <div class="admin-nav-section">
      <div class="admin-nav-title">Services</div>
      <a href="${_adm}boutique/produits.html"     class="admin-nav-link${_active('boutique/produits')}"><i data-lucide="shopping-bag"></i> Boutique</a>
      <a href="${_adm}boutique/commandes.html"    class="admin-nav-link${_active('boutique/commandes')}"><i data-lucide="package"></i> Commandes</a>
      <a href="${_adm}cosmetiques/produits.html"  class="admin-nav-link${_active('cosmetiques')}"><i data-lucide="flower-2"></i> Cosmétiques</a>
      <a href="${_adm}spa/services.html"          class="admin-nav-link${_active('spa/services')}"><i data-lucide="sparkles"></i> Spa</a>
      <a href="${_adm}restaurant/menu.html"       class="admin-nav-link${_active('restaurant/menu')}"><i data-lucide="utensils-crossed"></i> Restaurant</a>
      <a href="${_adm}studio-enr/reservations.html"   class="admin-nav-link${_active('studio-enr')}"><i data-lucide="mic"></i> Studio Enr.</a>
      <a href="${_adm}studio-photo/reservations.html" class="admin-nav-link${_active('studio-photo')}"><i data-lucide="camera"></i> Studio Photo</a>
      <a href="${_adm}evenementiel/demandes.html"     class="admin-nav-link${_active('evenementiel')}"><i data-lucide="party-popper"></i> Événementiel</a>
    </div>
    <div class="admin-nav-section">
      <div class="admin-nav-title">Gestion</div>
      <a href="${_adm}clients.html"     class="admin-nav-link${_active('/admin/clients')}"><i data-lucide="users"></i> Clients</a>
      <a href="${_adm}parametres.html"  class="admin-nav-link${_active('parametres')}"><i data-lucide="settings"></i> Paramètres</a>
    </div>
  </nav>
  <div class="admin-sidebar-footer">
    <button class="admin-logout-btn" onclick="dgdAuth.signOut().then(()=>window.location.href='${_root}index.html')">
      <i data-lucide="log-out"></i><span>Déconnexion</span>
    </button>
  </div>
</aside>
<div id="admin-sb-overlay" onclick="document.getElementById('admin-sidebar').classList.remove('open');this.style.display='none'" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.6);z-index:98;"></div>`;
  }

  function _inject() {
    const page = document.querySelector('.admin-page');
    if (!page || document.getElementById('admin-sidebar')) return;
    page.insertAdjacentHTML('afterbegin', _buildSidebar());
    if (window.innerWidth <= 1024) {
      const btn = document.getElementById('admin-sb-close');
      if (btn) btn.style.display = 'block';
    }
    if (typeof lucide !== 'undefined') lucide.createIcons();
  }

  /** Call on every admin page */
  window.initAdminPage = function () {
    const page = document.querySelector('.admin-page');
    if (page) page.style.visibility = 'hidden';

    window.addEventListener('dgdAuthReady', function () {
      if (!dgdAuth.isAdmin) {
        window.location.href = _root + 'index.html';
        return;
      }
      _inject();
      if (page) page.style.visibility = 'visible';
      if (typeof window.onAdminReady === 'function') window.onAdminReady();
    }, { once: true });
  };

  window.toggleAdminSidebar = function () {
    const sb = document.getElementById('admin-sidebar');
    const ov = document.getElementById('admin-sb-overlay');
    if (!sb) return;
    const open = sb.classList.toggle('open');
    if (ov) ov.style.display = open ? 'block' : 'none';
  };

  /* ── Modal helpers ─────────────────────────────────────────── */
  window.adminOpenModal = function (id) {
    const el = document.getElementById(id);
    if (el) el.classList.add('active');
  };
  window.adminCloseModal = function (id) {
    const el = document.getElementById(id);
    if (el) el.classList.remove('active');
  };

  /* ── Confirm delete ────────────────────────────────────────── */
  window.adminConfirm = function (msg) {
    return window.confirm(msg || 'Confirmer la suppression ?');
  };

  /* ── Status badge helper ───────────────────────────────────── */
  window.statusBadge = function (status) {
    const map = {
      pending:         'badge-pending',
      confirmed:       'badge-confirmed',
      completed:       'badge-completed',
      cancelled:       'badge-cancelled',
      proof_submitted: 'badge-new',
      paid:            'badge-confirmed',
      available:       'badge-confirmed',
      unavailable:     'badge-cancelled',
      active:          'badge-confirmed',
      inactive:        'badge-cancelled',
    };
    const cls = map[status] || 'badge-new';
    const lbl = {
      pending:         'En attente',
      confirmed:       'Confirmé',
      completed:       'Terminé',
      cancelled:       'Annulé',
      proof_submitted: 'Preuve soumise',
      paid:            'Payé',
    }[status] || status;
    return `<span class="badge ${cls}">${lbl}</span>`;
  };

  /* ── Format date ───────────────────────────────────────────── */
  window.fmtDate = function (d) {
    if (!d) return '—';
    return new Date(d).toLocaleDateString('fr-FR');
  };

  /* ── Mobile header HTML helper (call in each page) ─────────── */
  window.adminMobileHeader = function (title) {
    return `<div class="admin-mobile-bar">
      <button onclick="toggleAdminSidebar()" style="background:none;border:none;color:#fff;cursor:pointer;padding:6px;">
        <i data-lucide="menu" style="width:22px;height:22px;"></i>
      </button>
      <span style="font-size:1rem;font-weight:600;">${title}</span>
      <span style="width:34px;"></span>
    </div>`;
  };
})();

/* ══════════════════════════════════════════════════════════════
   AdminImageUpload — reusable multi-image upload widget
   Usage:
     1. In form HTML:  AdminImageUpload.render('my-upload', 'dgd-boutique', true)
     2. On open modal: AdminImageUpload.init('my-upload', existingUrlsArray)
     3. On save:       AdminImageUpload.getUrls('my-upload')  → string[]
   ══════════════════════════════════════════════════════════════ */
window.AdminImageUpload = (function () {
  const _state = {};   // { [id]: { urls: string[], uploading: number } }

  /* ── Build widget HTML ────────────────────────────────────── */
  function render(id, bucket, multiple) {
    const multi = multiple ? ' multiple' : '';
    return `
<div class="admin-upload-wrap">
  <div class="admin-upload-zone" id="uz-${id}"
       onclick="AdminImageUpload._triggerPick('${id}')"
       ondragover="AdminImageUpload._onDragOver(event,'uz-${id}')"
       ondragleave="AdminImageUpload._onDragLeave('uz-${id}')"
       ondrop="AdminImageUpload._onDrop(event,'${id}','${bucket}')">
    <i data-lucide="upload-cloud" style="width:28px;height:28px;color:#555;"></i>
    <p style="margin:6px 0 2px;color:#888;font-size:0.85rem;">${multiple ? 'Glisser des images ou cliquer pour sélectionner' : 'Glisser une image ou cliquer pour sélectionner'}</p>
    <p style="color:#555;font-size:0.75rem;">JPG, PNG, WEBP · max 5 MB ${multiple ? 'chacune' : ''}</p>
    <input type="file" id="fi-${id}" accept="image/*"${multi}
           style="display:none"
           onchange="AdminImageUpload._onPick(event,'${id}','${bucket}')">
  </div>
  <div id="up-progress-${id}" style="display:none;color:var(--clr-gold);font-size:0.8rem;margin-top:6px;text-align:center;">
    <i data-lucide="loader" style="width:14px;height:14px;vertical-align:middle;animation:spin 1s linear infinite;"></i> Upload en cours…
  </div>
  <div class="admin-upload-previews" id="up-prev-${id}"></div>
</div>`;
  }

  /* ── Init (call each time modal opens) ─────────────────────── */
  function init(id, existingUrls) {
    _state[id] = { urls: (existingUrls || []).filter(Boolean), uploading: 0 };
    _renderPreviews(id);
  }

  /* ── Get current URL list ────────────────────────────────── */
  function getUrls(id) {
    return (_state[id]?.urls || []);
  }

  /* ── Internal helpers ────────────────────────────────────── */
  function _triggerPick(id) {
    document.getElementById('fi-' + id)?.click();
  }

  function _onDragOver(e, zoneId) {
    e.preventDefault();
    document.getElementById(zoneId)?.classList.add('drag-over');
  }

  function _onDragLeave(zoneId) {
    document.getElementById(zoneId)?.classList.remove('drag-over');
  }

  function _onDrop(e, id, bucket) {
    e.preventDefault();
    document.getElementById('uz-' + id)?.classList.remove('drag-over');
    _uploadFiles(id, bucket, Array.from(e.dataTransfer.files));
  }

  function _onPick(e, id, bucket) {
    _uploadFiles(id, bucket, Array.from(e.target.files));
    e.target.value = '';
  }

  async function _uploadFiles(id, bucket, files) {
    if (!files.length) return;
    const prog = document.getElementById('up-progress-' + id);
    if (!_state[id]) _state[id] = { urls: [], uploading: 0 };
    _state[id].uploading += files.length;
    if (prog) { prog.style.display = 'block'; if (typeof lucide !== 'undefined') lucide.createIcons(); }

    for (const file of files) {
      if (file.size > 5 * 1024 * 1024) { alert(file.name + ' dépasse 5 MB.'); _state[id].uploading--; continue; }
      try {
        const ext  = file.name.split('.').pop().toLowerCase();
        const path = `admin/${Date.now()}-${Math.random().toString(36).slice(2)}.${ext}`;
        const { error } = await window.db.storage.from(bucket).upload(path, file, { upsert: false, contentType: file.type });
        if (error) throw error;
        const { data: urlData } = window.db.storage.from(bucket).getPublicUrl(path);
        _state[id].urls.push(urlData.publicUrl);
      } catch (err) {
        console.warn('Upload failed:', err.message);
        alert('Erreur upload: ' + err.message);
      }
      _state[id].uploading--;
    }

    if (prog && _state[id].uploading <= 0) prog.style.display = 'none';
    _renderPreviews(id);
  }

  function _remove(id, idx) {
    if (_state[id]) _state[id].urls.splice(idx, 1);
    _renderPreviews(id);
  }

  function _renderPreviews(id) {
    const container = document.getElementById('up-prev-' + id);
    if (!container) return;
    const urls = _state[id]?.urls || [];
    if (!urls.length) { container.innerHTML = ''; return; }
    container.innerHTML = urls.map((url, i) => `
      <div class="admin-upload-thumb">
        <img src="${url}" alt="Image ${i+1}">
        <button type="button" class="admin-upload-remove" onclick="AdminImageUpload._remove('${id}',${i})" title="Supprimer">×</button>
      </div>`).join('');
  }

  /* Public API */
  return { render, init, getUrls, _triggerPick, _onDragOver, _onDragLeave, _onDrop, _onPick, _remove };
})();
