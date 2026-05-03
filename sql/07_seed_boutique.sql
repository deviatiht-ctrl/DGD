-- Seed data for Boutique and Cosmetiques

INSERT INTO dgd_boutique_products (name, category, description, price, stock, sizes, is_active, is_featured, display_order) VALUES
('Robe Soie Noire DGD', 'Robes', 'Robe en soie naturelle, coupe fluid et élégante. Signature DGD.', 285, 15, ARRAY['XS','S','M','L','XL'], true, true, 1),
('Blazer Structuré Gold Edition', 'Blazers', 'Blazer architecturale avec détails dorés. Collection exclusive DGD.', 320, 8, ARRAY['S','M','L','XL'], true, true, 2),
('Pantalon Wide Leg Crème', 'Pantalons', 'Pantalon tailleur coupe large, laine mélangée premium.', 195, 12, ARRAY['XS','S','M','L'], true, false, 3),
('Chemise Lin Oversize', 'Chemises', 'Chemise oversize en lin naturel, coupe boxy contemporaine.', 145, 20, ARRAY['XS','S','M','L','XL','XXL'], true, false, 4),
('Mini Sac Cuir Or', 'Accessoires', 'Mini sac en cuir veau, fermoir doré, bandoulière chaîne.', 445, 5, NULL, true, true, 5),
('Ceinture Cuir Premium', 'Accessoires', 'Ceinture cuir veau nappa 3cm, boucle carrée dorée mat.', 125, 20, NULL, true, false, 6);

INSERT INTO dgd_cosmetiques_products (name, category, description, ingredients, price, stock, is_active, is_featured, display_order) VALUES
('Sérum Éclat Naturel', 'Soins Peau', 'Sérum concentré pour un teint éclatant et unifié. Usage matin et soir.', 'Niacinamide 10%, Vitamine C, Aloe Vera, Acide Hyaluronique', 89, 30, true, true, 1),
('Parfum DGD N°1 — Oud & Jasmin', 'Parfums', 'Fragrance orientale premium. Notes: bergamote, oud, jasmin, musc blanc.', null, 165, 20, true, true, 2),
('Huile Corps Luxe', 'Corps', 'Huile sèche nourrissante à l''argan et jojoba. Peau soyeuse en 60 secondes.', 'Huile Argan, Huile Jojoba, Vitamine E', 65, 25, true, false, 3),
('Kit Lèvres Signature', 'Maquillage', 'Duo gloss + liner longue durée. Teintes exclusives DGD.', null, 55, 40, true, true, 4);
