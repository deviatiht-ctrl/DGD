/**
 * DGD Group - SPA Services JS
 * All data loaded from Supabase dgd_spa_services
 */

let allSpaServices = [];

const SPA_FALLBACK_IMAGES = {
  'Soins Visage': 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?w=400&h=250&fit=crop',
  'Massages':     'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=400&h=250&fit=crop',
  'Nails':        'https://images.unsplash.com/photo-1604654894610-df63bc398371?w=400&h=250&fit=crop',
  'Coiffure':     'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=400&h=250&fit=crop',
  'Packages':     'https://images.unsplash.com/photo-1519699047748-de8e457a634e?w=400&h=250&fit=crop',
  'Maquillage':   'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=400&h=250&fit=crop',
  'default':      'https://images.unsplash.com/photo-1540555700478-4be289fbec3d?w=400&h=250&fit=crop',
};

function renderServices(services) {
  const grid = document.getElementById('services-grid');
  if (!grid) return;

  if (!services || services.length === 0) {
    grid.innerHTML = `
      <div style="grid-column:1/-1;text-align:center;padding:4rem 0;color:var(--clr-text-secondary)">
        <i data-lucide="sparkles" style="width:48px;height:48px;opacity:0.3;margin-bottom:1rem"></i>
        <p>Aucun soin disponible pour le moment.</p>
      </div>`;
    if (typeof lucide !== 'undefined') lucide.createIcons();
    return;
  }

  grid.innerHTML = services.map(s => {
    const img = s.image_url || SPA_FALLBACK_IMAGES[s.category] || SPA_FALLBACK_IMAGES['default'];
    return `
    <div class="spa-service-card">
      <div class="spa-service-image">
        <img src="${img}" alt="${s.name}" loading="lazy" style="aspect-ratio:16/9;object-fit:cover;width:100%">
      </div>
      <div class="spa-service-content">
        <span class="spa-service-category">${s.category}</span>
        <h3 class="spa-service-name">${s.name}</h3>
        <p class="spa-service-description">${s.description || ''}</p>
        <div class="spa-service-meta">
          <span class="spa-service-meta-item"><i data-lucide="clock"></i> ${s.duration_minutes} min</span>
        </div>
        <div class="spa-service-footer">
          <span class="spa-service-price">${s.price} HTG</span>
          <a href="reservation.html?service=${s.id}" class="spa-service-btn">Réserver</a>
        </div>
      </div>
    </div>`;
  }).join('');

  if (typeof lucide !== 'undefined') lucide.createIcons();
}

async function loadSpaServices() {
  const grid = document.getElementById('services-grid');
  if (!grid) return;

  if (!window.db) {
    grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-text-secondary)">
      <p>Connexion Supabase non configurée.</p></div>`;
    return;
  }

  grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-text-secondary)">
    <i data-lucide="loader" style="width:32px;height:32px;animation:spin 1s linear infinite"></i>
    <p style="margin-top:0.75rem">Chargement des soins…</p></div>`;
  if (typeof lucide !== 'undefined') lucide.createIcons();

  try {
    const { data, error } = await window.db
      .from('dgd_spa_services')
      .select('*')
      .eq('is_active', true)
      .order('display_order', { ascending: true });

    if (error) throw error;
    allSpaServices = data || [];
    renderServices(allSpaServices);
  } catch (err) {
    console.error('SPA services load error:', err);
    grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-error)">
      <i data-lucide="alert-circle" style="width:32px;height:32px"></i>
      <p style="margin-top:0.75rem">Erreur: ${err.message}</p></div>`;
    if (typeof lucide !== 'undefined') lucide.createIcons();
  }
}

document.addEventListener('DOMContentLoaded', () => {
  loadSpaServices();

  document.querySelectorAll('.spa-category-btn').forEach(btn => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.spa-category-btn').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      const cat = btn.textContent.trim();
      const filtered = cat === 'Tous'
        ? allSpaServices
        : allSpaServices.filter(s => s.category === cat);
      renderServices(filtered);
    });
  });
});
