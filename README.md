# FloraDesk · Base de données

## Le projet

FloraDesk est la base de données d'une pépinière. La gérante veut que toute l'équipe consulte et modifie les mêmes données depuis des postes différents : les plantes et leurs catégories, les fournisseurs (avec leurs prix d'achat), les clients et leurs commandes.

Ce dépôt contient la conception de la base (ERD, modèle des tables), puis les scripts SQL pour la créer, la remplir et l'interroger. La base tourne dans Docker (MySQL 8.4 et phpMyAdmin 5.2).

## L'ERD

![ERD](docs/erd.png)

Le fichier source est `docs/erd.drawio` (draw.io).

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

### Vérification de la normalisation

- **1FN** : chaque colonne contient une seule valeur (pas de liste).
- **2FN** : dans les tables de liaison, `prix_achat` dépend du couple (fournisseur, plante), et `quantite` et `prix_unitaire` dépendent du couple (commande, plante). Aucune colonne ne dépend d'une seule partie de la clé.
- **3FN** : aucune colonne ne dépend d'une autre colonne non clé. Les valeurs calculables (total d'une commande, valeur du stock, marge) ne sont pas stockées : elles sont calculées par des requêtes.


## Mes choix

**Les types**
- `id` en `INT AUTO_INCREMENT` : le numéro est donné automatiquement, sans doublon.
- Les prix en `DECIMAL(8,2)` et non en `FLOAT`, car `FLOAT` fait des erreurs d'arrondi sur l'argent.
- Les stocks et les quantités en `INT`, les dates en `DATE`.
- Les téléphones en `VARCHAR(20)` : on ne calcule pas avec un numéro de téléphone, et un `INT` perdrait le 0 du début.
- Le statut d'une commande en `VARCHAR(20)` avec un `CHECK` qui limite aux valeurs `en attente`, `livrée` et `annulée`.

**Les contraintes**
- `NOT NULL` sur les colonnes obligatoires.
- `UNIQUE` sur `categorie.nom` et `client.email`, comme le demandent les règles de gestion.
- `CHECK` sur `prix_vente` (supérieur à 0), `stock` (supérieur ou égal à 0) et `quantite` (au moins 1). J'ai ajouté deux `CHECK` de plus : `seuil_alerte` supérieur ou égal à 0 et `prix_achat` supérieur à 0.
- La clé étrangère `plante.categorie_id` empêche de supprimer une catégorie qui contient encore des plantes.

**Les tables de liaison**
- Une plante a plusieurs fournisseurs et un fournisseur plusieurs plantes : une seule colonne ne peut pas porter cette relation, d'où la table `fournisseur_plante`. Même raisonnement pour `commande_plante`.
- La clé primaire est composée des deux clés étrangères : le même couple ne peut pas apparaître deux fois.
- `prix_achat`, `quantite` et `prix_unitaire` sont dans ces tables parce qu'ils dépendent du couple, pas d'une seule entité.
- `prix_unitaire` est gardé dans la ligne de commande : si le prix de vente change plus tard, les anciennes commandes gardent leur prix.

**Le jeu de données**
Il respecte les minimums du brief et couvre les cas utiles aux requêtes : une catégorie sans plante, des plantes jamais commandées, un client sans commande, des plantes en stock critique, une plante avec plusieurs fournisseurs, et des commandes de statuts et de villes différents.

## Installer la base

Prérequis : Docker et le fichier `docker-compose.yml` du dépôt.

1. Démarrer MySQL et phpMyAdmin :
   ```
   docker compose up -d
   ```
2. Créer les tables :
   ```
   docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/schema.sql"
   ```
3. Insérer les données :
   ```
   docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/data.sql"
   ```
4. Les requêtes sont dans `requetes.sql` :
   ```
   docker compose exec db sh -c "mysql -uroot -proot floradesk < /projet/requetes.sql"
   ```

Les scripts doivent se lancer dans cet ordre : `schema.sql`, puis `data.sql`, puis `requetes.sql`.
phpMyAdmin est disponible sur http://localhost:8080.

Pour repartir d'une base vide :
```
docker compose down -v
docker compose up -d
```

## Auteur : 

>              Mohamed Id irrami

> YouCode - projet réalisée au sein d'une formation