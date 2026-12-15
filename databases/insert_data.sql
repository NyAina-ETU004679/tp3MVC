USE moto;

INSERT INTO motos (matricule_mot, modele_mot, versement_minimum_mot) VALUES
('1234 TAA', 'Honda CG 125', 25000.00),
('2345 TAB', 'Yamaha YBR 125', 30000.00),
('3456 TAC', 'Bajaj Boxer 150', 28000.00),
('4567 TAD', 'TVS Apache 160', 32000.00),
('5678 TAE', 'Honda XR 150', 35000.00);

INSERT INTO livreurs (nom_liv, prenom_liv, telephone_liv) VALUES
('Rakoto', 'Jean', '0341200001'),
('Rasoa', 'Hery', '0321200002'),
('Andria', 'Fanja', '0331200003'),
('Randria', 'Tiana', '0341200004'),
('Rabe', 'Mamy', '0321200005');


INSERT INTO depots (nom_dep, adresse_dep) VALUES
('Depot Ankorondrano', 'lot 52 E'),
('Depot Isotry', 'lot 12 B');

INSERT INTO zones (nom) VALUES
('Analakely'),
('Ivandry'),
('Ankorondrano'),
('Itaosy'),
('Ambohimanarina');

INSERT INTO desservir (id_dep, id_zon, distance_km_des) VALUES
(1, 1, 4.50),
(1, 2, 3.20),
(1, 3, 1.80),
(1, 4, 12.00),
(1, 5, 6.30),
(2, 1, 2.10),
(2, 2, 8.40),
(2, 3, 5.70),
(2, 4, 9.50),
(2, 5, 7.80);
