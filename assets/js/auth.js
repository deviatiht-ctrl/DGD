/**
 * DGD Group - Authentication Module
 * Handles login, registration, session management
 */

class DGDAuth {
  constructor() {
    this.user = null;
    this.session = null;
    this.isAdmin = false;
  }

  /**
   * Initialize auth state
   */
  async init() {
    try {
      if (!window.db) {
        window.dispatchEvent(new CustomEvent('dgdAuthReady'));
        return;
      }
      
      // Get current session
      const { data: { session }, error } = await window.db.auth.getSession();
      
      if (error) throw error;
      
      if (session) {
        this.session = session;
        this.user = session.user;
        await this.checkAdminStatus();
      }

      // Notify page that auth is ready
      window.dispatchEvent(new CustomEvent('dgdAuthReady', { detail: this }));

      // Listen for auth changes
      window.db.auth.onAuthStateChange(async (event, session) => {
        if (event === 'SIGNED_IN') {
          this.session = session;
          this.user = session.user;
          await this.checkAdminStatus();
          window.dispatchEvent(new CustomEvent('dgdAuthReady', { detail: this }));
        } else if (event === 'SIGNED_OUT') {
          this.session = null;
          this.user = null;
          this.isAdmin = false;
          document.body.classList.remove('is-admin');
          window.dispatchEvent(new CustomEvent('dgdAuthReady', { detail: this }));
        }
      });
    } catch (err) {
      console.error('Auth init error:', err);
      window.dispatchEvent(new CustomEvent('dgdAuthReady', { detail: this }));
    }
  }

  /**
   * Check if current user is admin
   */
  async checkAdminStatus() {
    if (!this.user) {
      this.isAdmin = false;
      return;
    }
    
    try {
      const { data, error } = await window.db
        .from('dgd_admins')
        .select('email')
        .eq('email', this.user.email)
        .single();
      
      if (error) throw error;
      
      this.isAdmin = !!data;
      
      // Add admin class to body
      if (this.isAdmin) {
        document.body.classList.add('is-admin');
      }
    } catch (err) {
      this.isAdmin = false;
    }
  }

  /**
   * Sign in with email/password
   */
  async signIn(email, password) {
    try {
      const { data, error } = await window.db.auth.signInWithPassword({
        email,
        password
      });

      if (error) throw error;

      this.user = data.user;
      this.session = data.session;
      await this.checkAdminStatus();
      this.updateUI();

      return { success: true, user: data.user };
    } catch (err) {
      return { success: false, error: err.message };
    }
  }

  /**
   * Sign up with email/password
   */
  async signUp(email, password, fullName) {
    try {
      const { data, error } = await window.db.auth.signUp({
        email,
        password,
        options: {
          data: { full_name: fullName }
        }
      });

      if (error) throw error;

      // Create client record
      if (data.user) {
        await window.db.from('dgd_clients').insert({
          id: data.user.id,
          email: email,
          full_name: fullName
        });
      }

      return { success: true, user: data.user };
    } catch (err) {
      return { success: false, error: err.message };
    }
  }

  /**
   * Sign out
   */
  async signOut() {
    try {
      const { error } = await window.db.auth.signOut();
      if (error) throw error;
      
      this.user = null;
      this.session = null;
      this.isAdmin = false;
      document.body.classList.remove('is-admin');
      this.updateUI();
      
      return { success: true };
    } catch (err) {
      return { success: false, error: err.message };
    }
  }

  /**
   * Reset password
   */
  async resetPassword(email) {
    try {
      const { error } = await window.db.auth.resetPasswordForEmail(email, {
        redirectTo: window.location.origin + '/pages/reset-password.html'
      });
      
      if (error) throw error;
      
      return { success: true };
    } catch (err) {
      return { success: false, error: err.message };
    }
  }

  /**
   * Update user profile
   */
  async updateProfile(updates) {
    try {
      if (!this.user) throw new Error('Not authenticated');
      
      const { error } = await window.db
        .from('dgd_clients')
        .update(updates)
        .eq('id', this.user.id);
      
      if (error) throw error;
      
      return { success: true };
    } catch (err) {
      return { success: false, error: err.message };
    }
  }

  /**
   * Require authentication - redirect if not logged in
   */
  requireAuth(redirectUrl = '/pages/login.html') {
    if (!this.user) {
      window.location.href = redirectUrl + '?redirect=' + encodeURIComponent(window.location.pathname);
      return false;
    }
    return true;
  }

  /**
   * Require admin - redirect if not admin
   */
  requireAdmin(redirectUrl = '/') {
    if (!this.isAdmin) {
      window.location.href = redirectUrl;
      return false;
    }
    return true;
  }

  /**
   * Update UI based on auth state
   * Nav auth UI is handled by dgd-nav-addon.js via dgdAuthReady event.
   * This just refreshes icons as a safety measure.
   */
  updateUI() {
    if (typeof lucide !== 'undefined') {
      lucide.createIcons();
    }
  }

  /**
   * Get user initials
   */
  getInitials() {
    if (!this.user) return '';
    const name = this.user.user_metadata?.full_name || this.user.email;
    return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2);
  }

  /**
   * Get current user
   */
  getUser() {
    return this.user;
  }

  /**
   * Check if authenticated
   */
  isAuthenticated() {
    return !!this.user;
  }
}

// Create global instance
const dgdAuth = new DGDAuth();

// Initialize on load
document.addEventListener('DOMContentLoaded', () => {
  dgdAuth.init();
});
