-- Catégories (n°6 n'a aucune plante)
INSERT INTO categorie (nom) VALUES
('Aromatiques'),
('Succulentes'),
('Plantes d''intérieur'),
('Arbres fruitiers'),
('Fleurs'),
('Plantes grimpantes');

-- Fournisseurs
INSERT INTO fournisseur (nom, ville, telephone) VALUES
('Pépinière Atlas', 'Marrakech', '0524000001'),
('Verde Maroc', 'Agadir', '0528000002'),
('Jardins du Nord', 'Tanger', '0539000003'),
('Flora Sud', 'Safi', '0524000004');

-- Clients (n°8 n'a aucune commande)
INSERT INTO client (nom, ville, telephone, email) VALUES
('Sara El Amrani', 'Safi', '0600000011', 'sara.elamrani@example.com'),
('Youssef Benali', 'Casablanca', '0600000012', 'youssef.benali@example.com'),
('Imane Idrissi', 'Marrakech', '0600000013', 'imane.idrissi@example.com'),
('Omar Alaoui', 'Safi', '0600000014', 'omar.alaoui@example.com'),
('Khadija Tazi', 'Rabat', '0600000015', 'khadija.tazi@example.com'),
('Hamza Berrada', 'Casablanca', '0600000016', 'hamza.berrada@example.com'),
('Salma Chraibi', 'Agadir', '0600000017', 'salma.chraibi@example.com'),
('Anas Lahlou', 'Tanger', '0600000018', 'anas.lahlou@example.com');

-- Plantes : nom, prix_vente, stock, seuil_alerte, categorie_id
-- Stock critique : Romarin, Cactus, Monstera, Lavande
INSERT INTO plante (nom, prix_vente, stock, seuil_alerte, categorie_id) VALUES
('Menthe', 25.50, 40, 10, 1),
('Basilic', 18.00, 30, 10, 1),
('Romarin', 30.00, 6, 8, 1),
('Aloe vera', 35.00, 25, 5, 2),
('Cactus', 15.00, 4, 6, 2),
('Echeveria', 22.00, 18, 5, 2),
('Ficus', 120.00, 10, 3, 3),
('Monstera', 150.00, 7, 7, 3),
('Pothos', 45.00, 20, 5, 3),
('Citronnier', 200.00, 5, 2, 4),
('Olivier', 250.00, 8, 3, 4),
('Rose', 40.00, 50, 15, 5),
('Lavande', 40.00, 8, 10, 5),
('Géranium', 20.00, 35, 10, 5),
('Hortensia', 60.00, 12, 4, 5);

-- Commandes : date_commande, statut, client_id
INSERT INTO commande (date_commande, statut, client_id) VALUES
('2026-11-03', 'livrée', 1),
('2026-11-10', 'livrée', 2),
('2026-11-17', 'livrée', 3),
('2026-11-24', 'livrée', 1),
('2026-12-01', 'en attente', 4),
('2026-12-03', 'livrée', 5),
('2026-12-05', 'annulée', 2),
('2026-12-08', 'livrée', 6),
('2026-12-10', 'en attente', 7),
('2026-12-12', 'livrée', 4);

-- Prix d'achat : fournisseur_id, plante_id, prix_achat
INSERT INTO fournisseur_plante (fournisseur_id, plante_id, prix_achat) VALUES
(1, 1, 12.00),
(2, 1, 10.50),
(1, 2, 8.00),
(2, 3, 14.00),
(4, 3, 15.50),
(3, 4, 18.00),
(3, 5, 6.00),
(2, 5, 7.00),
(2, 6, 9.00),
(1, 7, 70.00),
(3, 7, 65.00),
(3, 8, 95.00),
(4, 9, 25.00),
(1, 10, 120.00),
(1, 11, 150.00),
(4, 11, 140.00),
(2, 12, 20.00),
(4, 12, 22.00),
(1, 13, 15.00),
(4, 14, 10.00),
(2, 15, 35.00);

-- Lignes de commande : commande_id, plante_id, quantite, prix_unitaire
-- Pothos et Hortensia ne sont jamais commandées
INSERT INTO commande_plante (commande_id, plante_id, quantite, prix_unitaire) VALUES
(1, 1, 3, 25.50),
(1, 2, 2, 18.00),
(2, 12, 5, 40.00),
(2, 13, 2, 40.00),
(3, 7, 1, 120.00),
(3, 4, 2, 35.00),
(4, 1, 4, 24.00),
(4, 5, 6, 15.00),
(5, 10, 1, 200.00),
(6, 11, 1, 250.00),
(6, 3, 3, 30.00),
(7, 8, 1, 150.00),
(8, 12, 10, 40.00),
(8, 14, 4, 20.00),
(9, 6, 3, 22.00),
(10, 2, 5, 18.00),
(10, 5, 2, 15.00),
(10, 1, 2, 25.50);