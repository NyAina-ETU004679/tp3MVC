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

CREATE TABLE IF NOT EXISTS regle_salaire (
    id_reg INT AUTO_INCREMENT PRIMARY KEY,
    date_application_reg DATE NOT NULL,
    taux_superieur_reg DECIMAL(5, 4) NOT NULL,
    taux_inferieur_reg DECIMAL(5, 4) NOT NULL
);

ALTER TABLE tournees
ADD COLUMN id_reg INT NOT NULL;

ALTER TABLE tournees
ADD CONSTRAINT fk_tournee_regle
FOREIGN KEY (id_reg)
REFERENCES regle_salaire(id_reg);

ALTER TABLE tournees
ADD COLUMN id_reg INT NOT NULL,
ADD CONSTRAINT fk_tournee_regle FOREIGN KEY (id_reg) REFERENCES regle_salaire(id_reg);