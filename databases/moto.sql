CREATE DATABASE IF NOT EXISTS moto;
USE moto;

CREATE TABLE moto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    livreur_id INT NOT NULL,
    moto_id INT NOT NULL,
    debut_date DATE NOT NULL,
    fin_date DATE NULL,
    debut_heure TIME NOT NULL,
    fin_heure TIME NULL,
    recette_montant DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    carburant_montant DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    kilometres INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_tournee_livreur
        FOREIGN KEY (livreur_id) REFERENCES livreur(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_tournee_moto
        FOREIGN KEY (moto_id) REFERENCES moto(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ;