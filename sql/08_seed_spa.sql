-- Seed data for SPA services

INSERT INTO dgd_spa_services (name, category, description, duration_minutes, price, is_active, display_order) VALUES
('Soin Visage Signature DGD', 'Soins Visage', 'Soin profond hydratant et régénérant avec produits premium. Comprend nettoyage, gommage, masque et sérum.', 90, 120, true, 1),
('Massage Relaxant Corps Entier', 'Massages', 'Massage suédois relaxant utilisant des huiles essentielles biologiques. Idéal pour le stress et les tensions musculaires.', 60, 95, true, 2),
('Manucure Gel Luxe', 'Nails', 'Soin complet des mains + pose gel longue durée. Finition impeccable garantie 3 semaines.', 75, 65, true, 3),
('Pédicure Spa Premium', 'Nails', 'Bain de pieds, soin complet et pose vernis gel. Relaxation totale.', 90, 75, true, 4),
('Coiffure & Styling', 'Coiffure', 'Coupe, brushing et styling professionnel. Sur consultation.', 60, 80, true, 5),
('Package Jour de Mariée', 'Packages', 'Coiffure + Maquillage + Soin visage + Manucure. Package complet pour votre grand jour.', 240, 350, true, 6),
('Maquillage Événement', 'Maquillage', 'Maquillage professionnel longue durée pour tous types d''événements.', 60, 85, true, 7);
