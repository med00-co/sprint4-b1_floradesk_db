-- suppression

DROP TABLE IF EXISTS commande_plante;
DROP TABLE IF EXISTS fournisseur_plante;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;

-- Tables sans clé étrangère

CREATE TABLE categorie (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL UNIQUE            
);

CREATE TABLE fournisseur (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  ville VARCHAR(100) NOT NULL,
  telephone VARCHAR(20) NOT NULL              
);

CREATE TABLE client (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  ville VARCHAR(100) NOT NULL,
  telephone VARCHAR(20) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE         
);

-- Tables qui pointent vers les précédentes

CREATE TABLE plante (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prix_vente DECIMAL(8,2) NOT NULL CHECK (prix_vente > 0),   
  stock INT NOT NULL CHECK (stock >= 0),                     
  seuil_alerte INT NOT NULL DEFAULT 0 CHECK (seuil_alerte >= 0),
  categorie_id INT NOT NULL,
  FOREIGN KEY (categorie_id) REFERENCES categorie(id)       
);

CREATE TABLE commande (
  id INT AUTO_INCREMENT PRIMARY KEY,
  date_commande DATE NOT NULL,
  statut VARCHAR(20) NOT NULL DEFAULT 'en attente'
    CHECK (statut IN ('en attente', 'livrée', 'annulée')),
  client_id INT NOT NULL,
  FOREIGN KEY (client_id) REFERENCES client(id)
);

-- Tables de jointures

CREATE TABLE fournisseur_plante (
  fournisseur_id INT NOT NULL,
  plante_id INT NOT NULL,
  prix_achat DECIMAL(8,2) NOT NULL CHECK (prix_achat > 0),
  PRIMARY KEY (fournisseur_id, plante_id),                  
  FOREIGN KEY (fournisseur_id) REFERENCES fournisseur(id),
  FOREIGN KEY (plante_id) REFERENCES plante(id)
);

CREATE TABLE commande_plante (
  commande_id INT NOT NULL,
  plante_id INT NOT NULL,
  quantite INT NOT NULL CHECK (quantite >= 1),              
  prix_unitaire DECIMAL(8,2) NOT NULL CHECK (prix_unitaire > 0),
  PRIMARY KEY (commande_id, plante_id),
  FOREIGN KEY (commande_id) REFERENCES commande(id),
  FOREIGN KEY (plante_id) REFERENCES plante(id)
);