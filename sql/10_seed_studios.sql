-- Seed data for Studios and Event services

INSERT INTO dgd_studio_packages (name, description, duration_hours, price, inclusions, is_active, display_order) VALUES
('Session Demo', 'Parfait pour tester votre son et enregistrer une démo professionnelle.', 2, 80, ARRAY['Ingénieur son inclus','Mixage basique','Fichiers WAV haute qualité'], true, 1),
('Demi-Journée', 'Session intensive pour un ou plusieurs titres.', 5, 180, ARRAY['Ingénieur son inclus','Mixage professionnel','3 révisions incluses','Fichiers WAV + MP3'], true, 2),
('Journée Complète', 'La formule complète pour projets ambitieux.', 8, 280, ARRAY['Ingénieur son dédié','Mixage + mastering','Révisions illimitées','Tous formats de fichiers','Café/eau inclus'], true, 3),
('Podcast Recording', 'Enregistrement et production de votre podcast.', 3, 120, ARRAY['Ingénieur son inclus','Montage audio','Intro/Outro musicaux','Export MP3 optimisé'], true, 4);

INSERT INTO dgd_studio_engineers (name, specialties, bio, is_available) VALUES
('Jean-Pierre Audio', ARRAY['Hip-Hop','Kompa','Reggaeton','Pop'], 'Ingénieur son avec 10 ans d''expérience dans les studios de Miami et Port-au-Prince.', true),
('Marie-Ange Mix', ARRAY['Jazz','Soul','R&B','Acoustique'], 'Spécialiste du mixage et mastering. A travaillé avec les plus grands artistes haïtiens.', true);

INSERT INTO dgd_photo_packages (name, session_type, description, duration_hours, price, deliverables, is_active, display_order) VALUES
('Portrait Pro', 'Portrait', 'Session portrait professionnel pour CV, LinkedIn, biographie officielle.', 1.5, 95, ARRAY['15 photos retouchées','2 formats: web + impression','Galerie en ligne privée'], true, 1),
('Shooting Mode', 'Fashion', 'Shooting mode pour marques, stylistes et influenceurs.', 3, 220, ARRAY['40 photos retouchées','Direction artistique incluse','Galerie partageable'], true, 2),
('Produit E-commerce', 'Product', 'Photos produits professionnelles pour boutique en ligne.', 2, 150, ARRAY['20 produits / 3 angles chacun','Fond blanc + naturel','Livraison sous 48h'], true, 3),
('Vidéo Clip Musical', 'Video Clip', 'Production vidéo clip complet pour artistes.', 8, 800, ARRAY['Tournage full day','Montage + étalonnage','Fichier 4K + version réseaux','2 révisions'], true, 4),
('Événement', 'Event', 'Couverture photo et/ou vidéo d''un événement complet.', 4, 350, ARRAY['100+ photos retouchées','Galerie partageable','Livraison sous 72h'], true, 5);

INSERT INTO dgd_evenementiel_services (name, category, description, is_active, display_order) VALUES
('Décoration & Thématique', 'Décoration', 'Conception et réalisation complète de la décoration selon votre thème.', true, 1),
('Traiteur & Catering', 'Restauration', 'Menu sur mesure, service à table ou buffet. Cuisine haïtienne et internationale.', true, 2),
('Animation & DJ', 'Animation', 'DJ professionnel, animateur, sonorisaton et éclairage scénique.', true, 3),
('Photo & Vidéo Événement', 'Production', 'Couverture photo et vidéo professionnelle de votre événement.', true, 4),
('Location Matériel', 'Logistique', 'Tables, chaises, nappes, podium, tente, mobilier événementiel.', true, 5),
('Coordination Complète', 'Full Service', 'Package tout inclus: DGD gère votre événement de A à Z.', true, 6);
