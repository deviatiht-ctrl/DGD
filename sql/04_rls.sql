-- Enable RLS on all tables
ALTER TABLE dgd_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_admins ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_clients ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_cart ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_boutique_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_cosmetiques_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_spa_services ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_spa_reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_restaurant_menu ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_restaurant_reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_studio_packages ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_studio_engineers ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_studio_reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_photo_packages ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_photo_reservations ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_evenementiel_services ENABLE ROW LEVEL SECURITY;
ALTER TABLE dgd_evenementiel_demandes ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION is_dgd_admin()
RETURNS boolean AS $$
BEGIN
  RETURN EXISTS (SELECT 1 FROM dgd_admins WHERE email = auth.email());
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Settings
CREATE POLICY "dgd_settings_read" ON dgd_settings FOR SELECT USING (true);
CREATE POLICY "dgd_settings_admin" ON dgd_settings FOR ALL USING (is_dgd_admin());

-- Admins
CREATE POLICY "dgd_admins_only" ON dgd_admins FOR ALL USING (is_dgd_admin());

-- Clients
CREATE POLICY "dgd_clients_own" ON dgd_clients FOR ALL USING (auth.uid() = id OR is_dgd_admin());

-- Cart
CREATE POLICY "dgd_cart_own" ON dgd_cart FOR ALL USING (auth.uid() = user_id);

-- Orders
CREATE POLICY "dgd_orders_own" ON dgd_orders FOR SELECT USING (auth.uid() = user_id OR is_dgd_admin());
CREATE POLICY "dgd_orders_insert" ON dgd_orders FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_orders_admin" ON dgd_orders FOR UPDATE USING (is_dgd_admin());

-- Products: public read active, admin all
CREATE POLICY "dgd_boutique_read" ON dgd_boutique_products FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_boutique_admin" ON dgd_boutique_products FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_cosme_read" ON dgd_cosmetiques_products FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_cosme_admin" ON dgd_cosmetiques_products FOR ALL USING (is_dgd_admin());

-- Spa
CREATE POLICY "dgd_spa_svc_read" ON dgd_spa_services FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_spa_svc_admin" ON dgd_spa_services FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_spa_res_own" ON dgd_spa_reservations FOR SELECT USING (auth.uid() = user_id OR is_dgd_admin());
CREATE POLICY "dgd_spa_res_insert" ON dgd_spa_reservations FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_spa_res_admin" ON dgd_spa_reservations FOR UPDATE USING (is_dgd_admin());

-- Restaurant
CREATE POLICY "dgd_menu_public" ON dgd_restaurant_menu FOR SELECT USING (is_available = true OR is_dgd_admin());
CREATE POLICY "dgd_menu_admin" ON dgd_restaurant_menu FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_resto_res_own" ON dgd_restaurant_reservations FOR SELECT USING (auth.uid() = user_id OR is_dgd_admin());
CREATE POLICY "dgd_resto_res_insert" ON dgd_restaurant_reservations FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_resto_res_admin" ON dgd_restaurant_reservations FOR UPDATE USING (is_dgd_admin());

-- Studios
CREATE POLICY "dgd_studio_pkg_read" ON dgd_studio_packages FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_studio_pkg_admin" ON dgd_studio_packages FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_engineers_read" ON dgd_studio_engineers FOR SELECT USING (is_available = true OR is_dgd_admin());
CREATE POLICY "dgd_engineers_admin" ON dgd_studio_engineers FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_studio_res_own" ON dgd_studio_reservations FOR SELECT USING (auth.uid() = user_id OR is_dgd_admin());
CREATE POLICY "dgd_studio_res_insert" ON dgd_studio_reservations FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_studio_res_admin" ON dgd_studio_reservations FOR UPDATE USING (is_dgd_admin());

-- Photo
CREATE POLICY "dgd_photo_pkg_read" ON dgd_photo_packages FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_photo_pkg_admin" ON dgd_photo_packages FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_photo_res_own" ON dgd_photo_reservations FOR SELECT USING (auth.uid() = user_id OR is_dgd_admin());
CREATE POLICY "dgd_photo_res_insert" ON dgd_photo_reservations FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_photo_res_admin" ON dgd_photo_reservations FOR UPDATE USING (is_dgd_admin());

-- Événementiel
CREATE POLICY "dgd_event_svc_read" ON dgd_evenementiel_services FOR SELECT USING (is_active = true OR is_dgd_admin());
CREATE POLICY "dgd_event_svc_admin" ON dgd_evenementiel_services FOR ALL USING (is_dgd_admin());
CREATE POLICY "dgd_event_dem_insert" ON dgd_evenementiel_demandes FOR INSERT WITH CHECK (true);
CREATE POLICY "dgd_event_dem_admin" ON dgd_evenementiel_demandes FOR ALL USING (is_dgd_admin());
