# FloraDesk · Base de données

## Le projet

FloraDesk est la base de données d'une pépinière. La gérante veut que toute l'équipe consulte et modifie les mêmes données depuis des postes différents : les plantes et leurs catégories, les fournisseurs (avec leurs prix d'achat), les clients et leurs commandes.

Ce dépôt contient la conception de la base (ERD, modèle des tables), puis les scripts SQL pour la créer, la remplir et l'interroger. La base tourne dans Docker (MySQL 8.4 et phpMyAdmin 5.2).

## L'ERD

![ERD](docs/floradesk-erd.png)

Le fichier source est `docs/floradesk-erd.drawio` (draw.io).

### Les relations

| Relation | Lecture | Type |
|---|---|---|
| categorie – plante | Une catégorie regroupe zéro ou plusieurs plantes. Une plante appartient à une seule catégorie. | 1-N |
| client – commande | Un client passe zéro ou plusieurs commandes. Une commande appartient à un seul client. | 1-N |
| fournisseur – plante | Un fournisseur fournit une ou plusieurs plantes. Une plante peut avoir plusieurs fournisseurs, chacun avec son prix d'achat. | N-N |
| commande – plante | Une commande contient une ou plusieurs plantes, avec une quantité et le prix unitaire au moment de la commande. | N-N |

## Modèle des tables

Notation : `PK` = clé primaire, `#` = clé étrangère.

La base compte 7 tables : une par entité (5), plus une table de liaison pour chaque relation N-N (2).

```
categorie (id PK, nom)
plante (id PK, nom, prix_vente, stock, seuil_alerte, #categorie_id)
fournisseur (id PK, nom, ville, telephone)
client (id PK, nom, ville, telephone, email)
commande (id PK, date_commande, statut, #client_id)
fournisseur_plante (#fournisseur_id, #plante_id, prix_achat)
commande_plante (#commande_id, #plante_id, quantite, prix_unitaire)
```

### Clés primaires et clés étrangères

| Table | Clé primaire | Clés étrangères |
|---|---|---|
| categorie | id | aucune |
| plante | id | categorie_id → categorie(id) |
| fournisseur | id | aucune |
| client | id | aucune |
| commande | id | client_id → client(id) |
| fournisseur_plante | (fournisseur_id, plante_id) | fournisseur_id → fournisseur(id), plante_id → plante(id) |
| commande_plante | (commande_id, plante_id) | commande_id → commande(id), plante_id → plante(id) |

### Contraintes prévues (écrites dans `schema.sql` au J4)

- `categorie.nom` est unique.
- `client.email` est unique.
- `plante.prix_vente` est supérieur à 0, `plante.stock` est supérieur ou égal à 0.
- `commande_plante.quantite` est au moins 1.
- `commande.statut` vaut `en attente`, `livrée` ou `annulée`.
- Une catégorie qui contient encore des plantes ne peut pas être supprimée (clé étrangère `plante.categorie_id`).

### Vérification de la normalisation

- **1FN** : chaque colonne contient une seule valeur (pas de liste).
- **2FN** : dans les tables de liaison, `prix_achat` dépend du couple (fournisseur, plante), et `quantite` et `prix_unitaire` dépendent du couple (commande, plante). Aucune colonne ne dépend d'une seule partie de la clé.
- **3FN** : aucune colonne ne dépend d'une autre colonne non clé. Les valeurs calculables (total d'une commande, valeur du stock, marge) ne sont pas stockées : elles seront calculées par des requêtes.

### Corrections après la relecture en binôme

> À compléter après l'échange avec ton binôme : ce qu'il a relevé sur ton modèle, et ce que tu as corrigé dans l'ERD.

- ...

## Mes choix

> À compléter au J4 et au J5 : pourquoi ces types (`DECIMAL` pour les prix, `INT` pour les stocks, `DATE` pour les dates), ces contraintes, ces tables de liaison.

## Installer la base

> À compléter au J5 (ordre des scripts : `schema.sql`, puis `data.sql`; les requêtes sont dans `requetes.sql`).
