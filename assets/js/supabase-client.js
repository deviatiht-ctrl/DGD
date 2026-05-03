/**
 * DGD Group - Supabase Client
 * Initialize Supabase connection once, use everywhere
 * 
 * IMPORTANT: Replace with your actual Supabase credentials
 */

const SUPABASE_URL = 'https://naxbmvzkkcrjhqewwkte.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5heGJtdnpra2NyamhxZXd3a3RlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc4MDU0MjksImV4cCI6MjA5MzM4MTQyOX0.nO9BYjNBCnxSy3owIk38llTO-zATYiGXFR1hJzfsf4c';

// Initialize Supabase client
let supabaseClient = null;

function initSupabase() {
  if (typeof supabase !== 'undefined') {
    supabaseClient = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
    window.db = supabaseClient;
    return supabaseClient;
  }
  console.error('Supabase library not loaded');
  return null;
}

// Initialize when DOM is ready
document.addEventListener('DOMContentLoaded', () => {
  initSupabase();
});

// Export for modules
if (typeof module !== 'undefined' && module.exports) {
  module.exports = { initSupabase, supabaseClient };
}
