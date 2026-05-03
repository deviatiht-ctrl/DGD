/**
 * DGD Group - Shopping Cart Module
 * Shared cart for Boutique and Cosmetiques
 */

class DGDCart {
  constructor() {
    this.items = [];
    this.loadCart();
  }

  loadCart() {
    const stored = localStorage.getItem('dgd_cart');
    if (stored) {
      this.items = JSON.parse(stored);
    }
    this.updateUI();
  }

  saveCart() {
    localStorage.setItem('dgd_cart', JSON.stringify(this.items));
    this.updateUI();
  }

  addItem(product) {
    const existing = this.items.find(i => 
      i.id === product.id && 
      i.size === product.size && 
      i.color === product.color
    );
    
    if (existing) {
      existing.quantity += product.quantity || 1;
    } else {
      this.items.push({ ...product, quantity: product.quantity || 1 });
    }
    
    this.saveCart();
    this.showToast('Article ajouté au panier');
  }

  removeItem(index) {
    this.items.splice(index, 1);
    this.saveCart();
  }

  updateQuantity(index, quantity) {
    if (quantity < 1) {
      this.removeItem(index);
    } else {
      this.items[index].quantity = quantity;
      this.saveCart();
    }
  }

  getTotal() {
    return this.items.reduce((sum, item) => sum + (item.price * item.quantity), 0);
  }

  getCount() {
    return this.items.reduce((sum, item) => sum + item.quantity, 0);
  }

  clear() {
    this.items = [];
    this.saveCart();
  }

  updateUI() {
    const badges = document.querySelectorAll('#cart-count, .cart-badge');
    badges.forEach(badge => {
      badge.textContent = this.getCount();
    });
  }

  showToast(message) {
    const toast = document.createElement('div');
    toast.className = 'toast success';
    toast.textContent = message;
    document.body.appendChild(toast);
    setTimeout(() => toast.remove(), 3000);
  }
}

// Create global instance
const dgdCart = new DGDCart();
