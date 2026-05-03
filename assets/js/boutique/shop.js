/**
 * DGD Group - Boutique Shop JS
 * All product data loaded from Supabase dgd_boutique_products
 */

let allProducts = [];
let currentFilter = 'all';

/* ─── Render products from data array ──────────────── */
function renderProducts(products) {
  const grid = document.getElementById('products-grid');
  if (!grid) return;

  if (!products || products.length === 0) {
    grid.innerHTML = `
      <div style="grid-column:1/-1;text-align:center;padding:4rem 0;color:var(--clr-text-secondary)">
        <i data-lucide="package" style="width:48px;height:48px;margin-bottom:1rem;opacity:0.3"></i>
        <p>Aucun produit disponible pour le moment.</p>
      </div>`;
    if (typeof lucide !== 'undefined') lucide.createIcons();
    return;
  }

  grid.innerHTML = products.map(p => {
    const img = (p.images && p.images[0])
      ? p.images[0]
      : 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=533&fit=crop';
    const salePercent = p.sale_price
      ? Math.round((1 - p.sale_price / p.price) * 100) + '%'
      : null;
    return `
    <a href="product.html?id=${p.id}" class="product-card">
      <div class="product-image-wrapper">
        <img src="${img}" alt="${p.name}" loading="lazy" style="aspect-ratio:3/4;object-fit:cover;width:100%">
        ${salePercent ? `<span class="product-badge sale">-${salePercent}</span>` : ''}
        ${p.is_featured && !p.sale_price ? '<span class="product-badge new">Nouveau</span>' : ''}
        <div class="product-quick-actions">
          <button class="product-action-btn" onclick="quickAdd(event, '${p.id}')">
            Ajouter au panier
          </button>
        </div>
      </div>
      <div class="product-info">
        <p class="product-category">${p.category}</p>
        <h3 class="product-name">${p.name}</h3>
        <div class="product-price">
          <span class="product-price-current">${p.sale_price || p.price} HTG</span>
          ${p.sale_price ? `<span class="product-price-original">${p.price} HTG</span>` : ''}
        </div>
      </div>
    </a>`;
  }).join('');

  if (typeof lucide !== 'undefined') lucide.createIcons();
}

/* ─── Add to cart directly from grid ───────────────── */
function quickAdd(e, productId) {
  e.preventDefault();
  e.stopPropagation();
  const product = allProducts.find(p => p.id === productId);
  if (!product) return;
  if (typeof dgdCart !== 'undefined') {
    const img = (product.images && product.images[0]) ? product.images[0] : '';
    dgdCart.addItem({
      id: product.id,
      name: product.name,
      price: product.sale_price || product.price,
      image: img,
      category: product.category
    });
  }
}

/* ─── Load products from Supabase ───────────────────── */
async function loadProducts(filter) {
  const grid = document.getElementById('products-grid');
  if (!grid) return;

  grid.innerHTML = `
    <div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-text-secondary)">
      <i data-lucide="loader" style="width:32px;height:32px;animation:spin 1s linear infinite"></i>
      <p style="margin-top:0.75rem">Chargement des produits…</p>
    </div>`;
  if (typeof lucide !== 'undefined') lucide.createIcons();

  if (!window.db) {
    grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-text-secondary)">
      <p>Connexion Supabase non configurée. Ajoutez vos identifiants dans supabase-client.js</p></div>`;
    return;
  }

  try {
    let query = window.db
      .from('dgd_boutique_products')
      .select('*')
      .eq('is_active', true)
      .order('display_order', { ascending: true });

    const { data, error } = await query;
    if (error) throw error;

    allProducts = data || [];

    let filtered = allProducts;
    if (filter && filter !== 'all') {
      if (filter === 'soldes') {
        filtered = allProducts.filter(p => p.sale_price !== null && p.sale_price > 0);
      } else {
        filtered = allProducts.filter(p =>
          p.category && p.category.toLowerCase() === filter.toLowerCase()
        );
      }
    }

    renderProducts(filtered);
  } catch (err) {
    console.error('Boutique load error:', err);
    grid.innerHTML = `<div style="grid-column:1/-1;text-align:center;padding:3rem 0;color:var(--clr-error)">
      <i data-lucide="alert-circle" style="width:32px;height:32px"></i>
      <p style="margin-top:0.75rem">Erreur de chargement: ${err.message}</p>
    </div>`;
    if (typeof lucide !== 'undefined') lucide.createIcons();
  }
}

/* ─── Filter buttons ────────────────────────────────── */
document.addEventListener('DOMContentLoaded', () => {
  loadProducts('all');

  document.querySelectorAll('.filter-btn').forEach(btn => {
    btn.addEventListener('click', () => {
      document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
      btn.classList.add('active');
      currentFilter = btn.dataset.filter;

      if (allProducts.length > 0) {
        let filtered = allProducts;
        if (currentFilter !== 'all') {
          if (currentFilter === 'soldes') {
            filtered = allProducts.filter(p => p.sale_price !== null && p.sale_price > 0);
          } else {
            filtered = allProducts.filter(p =>
              p.category && p.category.toLowerCase() === currentFilter.toLowerCase()
            );
          }
        }
        renderProducts(filtered);
      } else {
        loadProducts(currentFilter);
      }
    });
  });

  const sortSelect = document.querySelector('.filter-sort');
  if (sortSelect) {
    sortSelect.addEventListener('change', () => {
      let sorted = [...allProducts];
      if (sortSelect.value === 'price-asc') sorted.sort((a, b) => (a.sale_price || a.price) - (b.sale_price || b.price));
      if (sortSelect.value === 'price-desc') sorted.sort((a, b) => (b.sale_price || b.price) - (a.sale_price || a.price));
      if (sortSelect.value === 'newest') sorted.sort((a, b) => new Date(b.created_at) - new Date(a.created_at));
      renderProducts(sorted);
    });
  }
});
