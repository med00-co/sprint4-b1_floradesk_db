-- 1. Les plantes avec le nom de leur catégorie, triées par nom
SELECT p.id, p.nom AS plante, c.nom AS categorie, p.prix_vente
FROM plante p
JOIN categorie c ON p.categorie_id = c.id
ORDER BY p.nom;

-- 2. Les plantes en stock critique (stock inférieur ou égal au seuil)
SELECT id, nom, stock, seuil_alerte
FROM plante
WHERE stock <= seuil_alerte;

-- 3. Le nombre de plantes par catégorie, catégories vides comprises
SELECT c.nom AS categorie, COUNT(p.id) AS nb_plantes
FROM categorie c
LEFT JOIN plante p ON p.categorie_id = c.id
GROUP BY c.id, c.nom;

-- 4. La valeur du stock (prix × stock) par catégorie
SELECT c.nom AS categorie, SUM(p.prix_vente * p.stock) AS valeur_stock
FROM categorie c
JOIN plante p ON p.categorie_id = c.id
GROUP BY c.id, c.nom;

-- 5. Les plantes jamais commandées
SELECT p.id, p.nom
FROM plante p
LEFT JOIN commande_plante cp ON cp.plante_id = p.id
WHERE cp.plante_id IS NULL;

-- 6. Les clients qui n'ont jamais commandé
SELECT c.id, c.nom, c.ville
FROM client c
LEFT JOIN commande co ON co.client_id = c.id
WHERE co.id IS NULL;

-- 7. Le détail de la commande n°1 : plantes, quantités, sous-totaux
SELECT p.nom AS plante, cp.quantite, cp.prix_unitaire,
       cp.quantite * cp.prix_unitaire AS sous_total
FROM commande_plante cp
JOIN plante p ON cp.plante_id = p.id
WHERE cp.commande_id = 1;

-- 8. Le total de chaque commande
SELECT commande_id, SUM(quantite * prix_unitaire) AS total
FROM commande_plante
GROUP BY commande_id
ORDER BY commande_id;

-- 9. Le chiffre d'affaires par ville (commandes livrées seulement)
SELECT cl.ville, SUM(cp.quantite * cp.prix_unitaire) AS chiffre_affaires
FROM commande co
JOIN client cl ON co.client_id = cl.id
JOIN commande_plante cp ON cp.commande_id = co.id
WHERE co.statut = 'livrée'
GROUP BY cl.ville;

-- 10. Les 3 plantes les plus vendues, en quantité
SELECT p.nom AS plante, SUM(cp.quantite) AS quantite_vendue
FROM commande_plante cp
JOIN plante p ON cp.plante_id = p.id
GROUP BY p.id, p.nom
ORDER BY quantite_vendue DESC
LIMIT 3;

-- 11. Le fournisseur le moins cher pour chaque plante
SELECT p.nom AS plante, f.nom AS fournisseur, fp.prix_achat
FROM fournisseur_plante fp
JOIN plante p ON fp.plante_id = p.id
JOIN fournisseur f ON fp.fournisseur_id = f.id
WHERE fp.prix_achat = (
  SELECT MIN(fp2.prix_achat)
  FROM fournisseur_plante fp2
  WHERE fp2.plante_id = fp.plante_id
)
ORDER BY p.nom;

-- 12. La marge de chaque plante (prix de vente moins le plus petit prix d'achat)
SELECT p.nom AS plante, p.prix_vente,
       MIN(fp.prix_achat) AS prix_achat_min,
       p.prix_vente - MIN(fp.prix_achat) AS marge
FROM plante p
JOIN fournisseur_plante fp ON fp.plante_id = p.id
GROUP BY p.id, p.nom, p.prix_vente;

-- 13. Le client qui a dépensé le plus (toutes commandes confondues)
SELECT cl.nom AS client, SUM(cp.quantite * cp.prix_unitaire) AS total_depense
FROM client cl
JOIN commande co ON co.client_id = cl.id
JOIN commande_plante cp ON cp.commande_id = co.id
GROUP BY cl.id, cl.nom
ORDER BY total_depense DESC
LIMIT 1;

-- 14. La vue vstockcritique
CREATE OR REPLACE VIEW vstockcritique AS
SELECT id, nom, stock, seuil_alerte
FROM plante
WHERE stock <= seuil_alerte;

SELECT * FROM vstockcritique;

-- 15. Un INSERT, un UPDATE et un DELETE (sur une catégorie de test)
INSERT INTO categorie (nom) VALUES ('Plantes aquatiques');

UPDATE categorie
SET nom = 'Plantes d''eau'
WHERE nom = 'Plantes aquatiques';

DELETE FROM categorie
WHERE nom = 'Plantes d''eau';