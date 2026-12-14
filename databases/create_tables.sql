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
USE cooperative_moto;

CREATE TABLE IF NOT EXISTS historique_versement_minimum (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    versement_minimum DECIMAL(10, 2) NOT NULL,
    date_debut_effet DATE NOT NULL,
    CONSTRAINT fk_hvm_moto
        FOREIGN KEY (id_moto) REFERENCES moto(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_versement_min_positif
        CHECK (versement_minimum >= 0)
) 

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
) 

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
) 