-- ============================================================
-- DGD Group — Fix Restaurant Image Seeds (File 13)
-- 11_update_seeds.sql referenced menu item names that don't
-- exist in 09_seed_restaurant.sql. This file applies the
-- correct image URLs matching the actual seeded names.
-- Safe to re-run (idempotent WHERE name = '...').
-- Run AFTER files 01–12.
-- ============================================================

-- ─── Entrées ─────────────────────────────────────────────────
UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&h=350&fit=crop'
WHERE name = 'Salade Avocat & Crevettes';

UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=500&h=350&fit=crop'
WHERE name = 'Soupe de Gimon DGD';

-- ─── Plats Principaux ────────────────────────────────────────
UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=500&h=350&fit=crop'
WHERE name = 'Langouste Grillée Sauce Créole';

UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1516684732162-798a0062be99?w=500&h=350&fit=crop'
WHERE name = 'Poulet Rôti aux Herbes';

UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=500&h=350&fit=crop'
WHERE name = 'Tassot Kabrit Premium';

UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=500&h=350&fit=crop'
WHERE name = 'Risotto Champignons & Truffe';

-- ─── Desserts ────────────────────────────────────────────────
UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1470324161839-ce2bb6fa6bc3?w=500&h=350&fit=crop'
WHERE name = 'Fondant Chocolat DGD';

UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1488900128323-21503983a07e?w=500&h=350&fit=crop'
WHERE name = 'Crème Brûlée à la Vanille';

-- ─── Boissons ────────────────────────────────────────────────
UPDATE dgd_restaurant_menu
SET image_url = 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=500&h=350&fit=crop'
WHERE category = 'Boissons';
