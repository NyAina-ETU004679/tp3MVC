CREATE DATABASE IF NOT EXISTS moto;
USE moto;

CREATE TABLE motos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE tournees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    livreur_id INT NOT NULL,
    moto_id INT NOT NULL,
    debut_date DATE NOT NULL,
    fin_date DATE NULL,
    debut_heure TIME NOT NULL,
    fin_heure TIME NULL,
    recette_montant DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    carburant_montant DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    kilometres INT NOT NULL DEFAULT 0
);

alter table tournees
add constraint fk_tournee_livreur
foreign key (livreur_id)
references livreurs(id);

alter table tournees
add constraint fk_tournee_moto
foreign key (moto_id)
references motos(id);

CREATE TABLE IF NOT EXISTS pannes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL, 
    motif VARCHAR(255) NULL,
    CONSTRAINT fk_panne_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_dates_panne
        CHECK (date_fin IS NULL OR date_fin >= date_debut)
) 

CREATE INDEX idx_panne_moto_dates ON pannes (id_moto, date_debut, date_fin);

CREATE TABLE depots (
    id_depot INT PRIMARY KEY AUTO_INCREMENT,
    nom TEXT NOT NULL UNIQUE,
    adresse TEXT
);

CREATE TABLE zones (
    id_zone INT PRIMARY KEY AUTO_INCREMENT,
    nom TEXT NOT NULL UNIQUE
);