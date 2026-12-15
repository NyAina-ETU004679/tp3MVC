CREATE DATABASE IF NOT EXISTS moto;
USE moto;

CREATE OR REPLACE TABLE motos (
    id_mot INT PRIMARY KEY AUTO_INCREMENT,
    matricule_mot VARCHAR(20) NOT NULL UNIQUE,
    modele_mot VARCHAR(100) NOT NULL,
    versement_minimum_mot DECIMAL(12, 2) NOT NULL
);

CREATE OR REPLACE TABLE livreurs (
    id_liv INT PRIMARY KEY AUTO_INCREMENT,
    nom_liv VARCHAR(100) NOT NULL,
    prenom_liv VARCHAR(100) NOT NULL,
    telephone_liv VARCHAR(25)
);

CREATE OR REPLACE TABLE tournees (
    id_tou INT AUTO_INCREMENT PRIMARY KEY,
    id_liv INT NOT NULL,
    id_mot INT NOT NULL,
    id_dep INT NOT NULL,
    id_zon INT NOT NULL,
    debut_date DATE NOT NULL,
    fin_date DATE NULL,
    debut_heure TIME NOT NULL,
    fin_heure TIME NULL,
    recette_tou DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    carburant_tou DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    kilometres INT NOT NULL DEFAULT 0
);

alter table tournees
add constraint fk_tournee_livreur
foreign key (id_liv)
references livreurs(id_liv);

alter table tournees
add constraint fk_tournee_moto
foreign key (id_mot)
references motos(id_mot);

CREATE OR REPLACE TABLE pannes (
    id_pan INT AUTO_INCREMENT PRIMARY KEY,
    id_mot INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL, 
    motif VARCHAR(255) NULL
);

ALTER TABLE pannes
ADD CONSTRAINT fk_panne_moto FOREIGN KEY (id_mot) REFERENCES motos(id_mot);

CREATE OR REPLACE TABLE depots (
    id_dep INT PRIMARY KEY AUTO_INCREMENT,
    nom_dep TEXT NOT NULL,
    adresse_dep TEXT
);

CREATE OR REPLACE TABLE zones (
    id_zon INT PRIMARY KEY AUTO_INCREMENT,
    nom TEXT NOT NULL
);

CREATE OR REPLACE TABLE desservir (
    id_dep INT NOT NULL,
    id_zon INT NOT NULL,
    distance_km_des DECIMAL(8, 2) NOT NULL
);

ALTER TABLE desservir
ADD CONSTRAINT pk_desservir PRIMARY KEY (id_dep, id_zon);

ALTER TABLE desservir
ADD CONSTRAINT fk_desservir_depot FOREIGN KEY (id_dep) REFERENCES depots(id_dep),
ADD CONSTRAINT fk_desservir_zone FOREIGN KEY (id_zon) REFERENCES zones(id_zon);

CREATE TABLE IF NOT EXISTS historique_versement_minimum (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    versement_minimum DECIMAL(12, 2) NOT NULL,
    date_debut_effet DATE NOT NULL,
    CONSTRAINT fk_hvm_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_versement_min_positif
        CHECK (versement_minimum >= 0)
) ;

CREATE TABLE IF NOT EXISTS parametre_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    taux_inferieur DECIMAL(5, 4) NOT NULL,
    taux_superieur DECIMAL(5, 4) NOT NULL,
    date_debut_effet DATE NOT NULL,
    CONSTRAINT chk_taux_valides
        CHECK (
            taux_inferieur >= 0 AND taux_inferieur <= 1
            AND taux_superieur >= 0 AND taux_superieur <= 1
        )
) ;

CREATE TABLE IF NOT EXISTS salaire_journalier (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_jour DATE NOT NULL,
    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    versement_total DECIMAL(10, 2) NOT NULL,
    versement_min_retenu DECIMAL(10, 2) NOT NULL,
    taux_applique DECIMAL(5, 4) NOT NULL,
    montant_salaire DECIMAL(10, 2) NOT NULL,
    UNIQUE KEY uk_jour_livreur_moto (date_jour, id_livreur, id_moto),
    CONSTRAINT fk_sj_livreur
        FOREIGN KEY (id_livreur) REFERENCES livreur(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_sj_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ;