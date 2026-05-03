-- Seed data for Restaurant menu

INSERT INTO dgd_restaurant_menu (name, category, description, price, is_vegetarian, is_available, is_special, display_order) VALUES
('Salade Avocat & Crevettes', 'Entrées', 'Salade fraîche avec avocat crémeux, crevettes grillées, vinaigrette citron.', 18, false, true, false, 1),
('Soupe de Gimon DGD', 'Entrées', 'Soupe maison au gimon avec herbes fraîches et crème légère.', 12, true, true, true, 2),
('Langouste Grillée Sauce Créole', 'Plats Principaux', 'Langouste fraîche grillée, sauce créole maison, riz blanc et légumes du marché.', 65, false, true, true, 3),
('Poulet Rôti aux Herbes', 'Plats Principaux', 'Demi-poulet rôti lentement aux herbes de Provence, garnitures de saison.', 35, false, true, false, 4),
('Tassot Kabrit Premium', 'Plats Principaux', 'Tassot de cabri mariné et frit à la perfection, légumes sautés et bannann pèze.', 40, false, true, false, 5),
('Risotto Champignons & Truffe', 'Plats Principaux', 'Risotto crémeux aux champignons sauvages et huile de truffe noire.', 42, true, true, false, 6),
('Fondant Chocolat DGD', 'Desserts', 'Fondant au chocolat noir 70% avec boule de glace vanille artisanale.', 15, true, true, true, 7),
('Crème Brûlée à la Vanille', 'Desserts', 'Classique crème brûlée à la vanille de Madagascar. Flambage devant vous.', 14, true, true, false, 8),
('Jus Naturels Maison', 'Boissons', 'Jus frais du jour — citron gingembre, tamarin, corossol, cerise.', 8, true, true, false, 9),
('Cocktails Signature DGD', 'Boissons', 'Cocktails exclusifs créés par notre barman. Sans alcool disponible.', 14, true, true, false, 10);
