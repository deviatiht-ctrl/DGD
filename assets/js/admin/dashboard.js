/**
 * DGD Group - Admin Dashboard JS
 */

// Wait for async auth init to complete before checking admin status
window.addEventListener('dgdAuthReady', function onReady() {
  window.removeEventListener('dgdAuthReady', onReady);
  if (!dgdAuth.isAdmin) {
    window.location.href = '../../index.html';
    return;
  }
  loadDashboardData();
}, { once: true });

async function loadDashboardData() {
  try {
    if (!window.db) return;
    
    // Load stats from Supabase
    const today = new Date().toISOString().split('T')[0];
    
    // Get today's orders
    const { data: orders, error: ordersError } = await window.db
      .from('dgd_orders')
      .select('*')
      .gte('created_at', today);
    
    // Get pending reservations
    const { data: reservations, error: resError } = await window.db
      .from('dgd_spa_reservations')
      .select('*')
      .eq('status', 'pending');
    
    // Update stats UI
    if (orders) {
      const total = orders.reduce((sum, o) => sum + o.total, 0);
      document.querySelector('.admin-stat-card:nth-child(1) .admin-stat-value').textContent = 
        total.toLocaleString() + ' HTG';
      document.querySelector('.admin-stat-card:nth-child(3) .admin-stat-value').textContent = 
        orders.length;
    }
    
    if (reservations) {
      document.querySelector('.admin-stat-card:nth-child(2) .admin-stat-value').textContent = 
        reservations.length;
    }
    
  } catch (err) {
    console.error('Error loading dashboard:', err);
  }
}
