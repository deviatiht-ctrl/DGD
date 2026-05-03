-- ============================================================
-- DGD Group — Missing image_url Columns + Seeds (File 14)
-- 1. Adds image_url column to dgd_studio_packages and
--    dgd_photo_packages (missing from original schema).
-- 2. Seeds image URLs for studio packages, photo packages
--    (correction), evenementiel services, and engineers.
-- Safe to re-run (idempotent ALTERs + WHERE name matches).
-- Run AFTER files 01–13.
-- ============================================================

-- ─── Add missing image_url columns ───────────────────────────
ALTER TABLE dgd_studio_packages
  ADD COLUMN IF NOT EXISTS image_url text;

ALTER TABLE dgd_photo_packages
  ADD COLUMN IF NOT EXISTS image_url text;

ALTER TABLE dgd_studio_engineers
  ADD COLUMN IF NOT EXISTS photo_url text;

-- ─── Studio Enregistrement Packages — image_url ───────────────
UPDATE dgd_studio_packages
SET image_url = 'https://images.unsplash.com/photo-1598488035139-bdbb2231ce04?w=600&h=400&fit=crop'
WHERE name = 'Session Demo';

UPDATE dgd_studio_packages
SET image_url = 'https://images.unsplash.com/photo-1520523839897-bd0b52f945a0?w=600&h=400&fit=crop'
WHERE name = 'Demi-Journée';

UPDATE dgd_studio_packages
SET image_url = 'https://images.unsplash.com/photo-1571330735066-03aaa9429d89?w=600&h=400&fit=crop'
WHERE name = 'Journée Complète';

UPDATE dgd_studio_packages
SET image_url = 'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?w=600&h=400&fit=crop'
WHERE name = 'Podcast Recording';

-- ─── Studio Engineers — photo_url ────────────────────────────
UPDATE dgd_studio_engineers
SET photo_url = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=300&fit=crop&facepad=2&faces=1'
WHERE name = 'Jean-Pierre Audio';

UPDATE dgd_studio_engineers
SET photo_url = 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300&h=300&fit=crop&facepad=2&faces=1'
WHERE name = 'Marie-Ange Mix';

-- ─── Studio Photo Packages — image_url ───────────────────────
-- (column now exists; 11_update_seeds.sql updates will now work,
--  but we also apply them here directly for safety)
UPDATE dgd_photo_packages
SET image_url = 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=500&h=350&fit=crop'
WHERE name ILIKE '%Portrait%';

UPDATE dgd_photo_packages
SET image_url = 'https://images.unsplash.com/photo-1532635241-17e820acc59f?w=500&h=350&fit=crop'
WHERE name ILIKE '%Mode%' OR name ILIKE '%Fashion%';

UPDATE dgd_photo_packages
SET image_url = 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=500&h=350&fit=crop'
WHERE name ILIKE '%Produit%' OR name ILIKE '%E-commerce%';

UPDATE dgd_photo_packages
SET image_url = 'https://images.unsplash.com/photo-1492691527719-9d1e07e534b4?w=500&h=350&fit=crop'
WHERE name ILIKE '%Clip%' OR name ILIKE '%Vidéo%' OR name ILIKE '%Video%';

UPDATE dgd_photo_packages
SET image_url = 'https://images.unsplash.com/photo-1519225421980-715cb0215aed?w=500&h=350&fit=crop'
WHERE name ILIKE '%Événement%' OR name ILIKE '%Event%';

-- ─── Événementiel Services — image_url ───────────────────────
UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1478146059778-26028b07395a?w=600&h=400&fit=crop'
WHERE name ILIKE '%Décoration%';

UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1555244162-803834f70033?w=600&h=400&fit=crop'
WHERE name ILIKE '%Traiteur%' OR name ILIKE '%Catering%';

UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=600&h=400&fit=crop'
WHERE name ILIKE '%Animation%' OR name ILIKE '%DJ%';

UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=600&h=400&fit=crop'
WHERE name ILIKE '%Photo%' OR name ILIKE '%Vidéo%';

UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1519741347686-c1e0aadf4611?w=600&h=400&fit=crop'
WHERE name ILIKE '%Location%' OR name ILIKE '%Matériel%';

UPDATE dgd_evenementiel_services
SET image_url = 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?w=600&h=400&fit=crop'
WHERE name ILIKE '%Coordination%' OR name ILIKE '%Full%';
