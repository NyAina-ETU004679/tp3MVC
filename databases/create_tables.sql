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