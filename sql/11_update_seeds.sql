-- ============================================================
-- DGD Group — SQL Update Seeds (File 11)
-- Adds image URLs to existing seed rows so pages render photos.
-- Safe to re-run (UPDATE ... WHERE name = '...' is idempotent).
-- Run AFTER files 01–10.
-- ============================================================

-- ─── Boutique Products — images[] ───────────────────────────

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=600&h=750&fit=crop']
WHERE name = 'Robe Soie Noire DGD';

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1591047139829-d91aecb6caea?w=600&h=750&fit=crop']
WHERE name = 'Blazer Structuré Gold Edition';

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=600&h=750&fit=crop']
WHERE name = 'Pantalon Wide Leg Crème';

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600&h=750&fit=crop']
WHERE name = 'Chemise Lin Oversize';

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&h=750&fit=crop']
WHERE name = 'Mini Sac Cuir Or';

UPDATE dgd_boutique_products
SET images = ARRAY['https://images.unsplash.com/photo-1624222247344-550fb60583dc?w=600&h=750&fit=crop']
WHERE name = 'Ceinture Cuir Premium';

-- ─── Cosmétiques Products — images[] ────────────────────────

UPDATE dgd_cosmetiques_products
SET images = ARRAY['https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=600&h=600&fit=crop']
WHERE name ILIKE '%Sérum%';

UPDATE dgd_cosmetiques_products
SET images = ARRAY['https://images.unsplash.com/photo-1608248597279-f99d160bfcbc?w=600&h=600&fit=crop']
WHERE name ILIKE '%Crème%';

UPDATE dgd_cosmetiques_products
SET images = ARRAY['https://images.unsplash.com/photo-1599305445671-ac291c95aaa9?w=600&h=600&fit=crop']
WHERE name ILIKE '%Huile%';

-- ─── Restaurant Menu — image_url ────────────────────────────

-- Entrées
UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1604909052743-94e838986d24?w=500&h=350&fit=crop'
WHERE name = 'Accras de Morue DGD';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500&h=350&fit=crop'
WHERE name ILIKE '%Salade%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=500&h=350&fit=crop'
WHERE name ILIKE '%Carpaccio%';

-- Plats Principaux
UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=500&h=350&fit=crop'
WHERE name ILIKE '%Griots%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=500&h=350&fit=crop'
WHERE name ILIKE '%Poisson%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1625943553852-781f4f0e5e0f?w=500&h=350&fit=crop'
WHERE name ILIKE '%Lambi%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1516684732162-798a0062be99?w=500&h=350&fit=crop'
WHERE name ILIKE '%Poulet%';

-- Desserts
UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1488900128323-21503983a07e?w=500&h=350&fit=crop'
WHERE name ILIKE '%Papaye%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1470324161839-ce2bb6fa6bc3?w=500&h=350&fit=crop'
WHERE name ILIKE '%Fondant%';

UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=500&h=350&fit=crop'
WHERE name ILIKE '%Pudding%' OR name ILIKE '%Gâteau%';

-- Boissons
UPDATE dgd_restaurant_menu SET image_url = 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=500&h=350&fit=crop'
WHERE category = 'Boissons';

-- ─── SPA Services — image_url ───────────────────────────────

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?w=500&h=300&fit=crop'
WHERE category = 'Soins Visage';

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=500&h=300&fit=crop'
WHERE category = 'Massages';

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1604654894610-df63bc398371?w=500&h=300&fit=crop'
WHERE category = 'Nails';

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1560066984-138dadb4c035?w=500&h=300&fit=crop'
WHERE category = 'Coiffure';

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1519699047748-de8e457a634e?w=500&h=300&fit=crop'
WHERE category = 'Packages';

UPDATE dgd_spa_services SET image_url = 'https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=500&h=300&fit=crop'
WHERE category = 'Maquillage';

-- ─── Studio Photo Packages — image_url ──────────────────────
-- Column was missing from original schema; add it safely first.
ALTER TABLE dgd_photo_packages
  ADD COLUMN IF NOT EXISTS image_url text;

UPDATE dgd_photo_packages SET image_url = 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=500&h=350&fit=crop'
WHERE name ILIKE '%Portrait%';

UPDATE dgd_photo_packages SET image_url = 'https://images.unsplash.com/photo-1532635241-17e820acc59f?w=500&h=350&fit=crop'
WHERE name ILIKE '%Mode%' OR name ILIKE '%Fashion%';

UPDATE dgd_photo_packages SET image_url = 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=500&h=350&fit=crop'
WHERE name ILIKE '%Produit%' OR name ILIKE '%E-commerce%';

UPDATE dgd_photo_packages SET image_url = 'https://images.unsplash.com/photo-1492691527719-9d1e07e534b4?w=500&h=350&fit=crop'
WHERE name ILIKE '%Clip%' OR name ILIKE '%Vid%';

UPDATE dgd_photo_packages SET image_url = 'https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=500&h=350&fit=crop'
WHERE name ILIKE '%\u00c9v\u00e9nement%' OR name ILIKE '%Event%';
