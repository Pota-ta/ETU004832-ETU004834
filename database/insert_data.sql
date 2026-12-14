-- =====================================================
-- PROJET : COOPERATIVE DE LIVRAISON A MOTO
-- PARTIE 2 : JEU DE DONNEES DE TEST
-- BINOME 1
-- SGBD : MYSQL
-- =====================================================

USE cooperative_moto;


-- =====================================================
-- 2.2 INSERTION DES MOTOS
-- =====================================================

INSERT INTO moto (id_moto, marque, modele, immatriculation)
VALUES
(1, 'Yamaha', 'Crypton', '1010 TAA'),
(2, 'Honda', 'Wave', '2020 TAA'),
(3, 'Suzuki', 'Smash', '3030 TAA'),
(4, 'TVS', 'Neo', '4040 TAA');


-- =====================================================
-- 2.2 INSERTION DES LIVREURS
-- =====================================================

INSERT INTO livreur (id_livreur, nom, prenom)
VALUES
(1, 'Rakoto', 'Jean'),
(2, 'Rabe', 'Michel'),
(3, 'Randria', 'Paul'),
(4, 'Andry', 'Hery');


-- =====================================================
-- 2.3 INSERTION DES DEPOTS
-- =====================================================

INSERT INTO depot (id_depot, nom)
VALUES
(1, 'Depot A'),
(2, 'Depot B');


-- =====================================================
-- 2.3 INSERTION DES ZONES
-- =====================================================

INSERT INTO zone (id_zone, nom)
VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Ankorondrano'),
(4, 'Ambohimanarina');


-- =====================================================
-- 2.3 INSERTION DES DISTANCES DEPOT-ZONE
-- Distance en kilometres pour un aller simple
-- =====================================================

INSERT INTO distance_depot_zone
(id_depot, id_zone, distance_km)
VALUES
(1, 1, 3),
(1, 2, 8),
(1, 3, 5),
(1, 4, 7),
(2, 1, 4),
(2, 2, 6),
(2, 3, 3),
(2, 4, 9);


-- =====================================================
-- 2.4 INSERTION DES TOURNEES
-- Periode : Novembre et Decembre 2026
-- Plusieurs tournees par jour
-- =====================================================

INSERT INTO tournee
(id_tournee, date_debut, date_fin,
 id_moto, id_livreur, id_depot, id_zone,
 recette, montant_carburant)
VALUES

-- 03 NOVEMBRE 2026

(1, '2026-11-03 08:00:00', '2026-11-03 09:30:00',
 1, 1, 1, 1, 20000, 4000),

(2, '2026-11-03 10:00:00', '2026-11-03 11:30:00',
 2, 2, 1, 2, 35000, 7000),

(3, '2026-11-03 13:00:00', '2026-11-03 14:30:00',
 3, 3, 2, 3, 25000, 5000),


-- 04 NOVEMBRE 2026

(4, '2026-11-04 08:00:00', '2026-11-04 09:30:00',
 2, 1, 1, 3, 30000, 6000),

(5, '2026-11-04 10:00:00', '2026-11-04 11:30:00',
 4, 4, 2, 4, 18000, 3000),


-- 10 NOVEMBRE 2026

(6, '2026-11-10 08:00:00', '2026-11-10 09:30:00',
 3, 3, 1, 2, 40000, 8000),

(7, '2026-11-10 10:00:00', '2026-11-10 11:30:00',
 4, 4, 2, 1, 22000, 4500),


-- 28 NOVEMBRE 2026

(8, '2026-11-28 08:00:00', '2026-11-28 09:30:00',
 1, 2, 1, 4, 28000, 5500),


-- 03 DECEMBRE 2026

(9, '2026-12-03 08:00:00', '2026-12-03 09:30:00',
 1, 1, 1, 1, 25000, 5000),

(10, '2026-12-03 10:00:00', '2026-12-03 11:30:00',
 2, 2, 2, 2, 32000, 6500),


-- 05 DECEMBRE 2026

(11, '2026-12-05 08:00:00', '2026-12-05 09:30:00',
 3, 3, 1, 2, 40000, 8000),

(12, '2026-12-05 10:00:00', '2026-12-05 11:30:00',
 4, 4, 2, 1, 18000, 3000);


-- =====================================================
-- 2.5 CAS DU CHANGEMENT DE MOTO
-- Le livreur 1 utilise :
-- Moto 1 le 03 novembre
-- Moto 2 le 04 novembre
-- =====================================================

-- Ce cas est deja represente dans les tournees 1 et 4.
-- Livreur 1 : Moto 1 le 03/11/2026.
-- Livreur 1 : Moto 2 le 04/11/2026.


-- =====================================================
-- 2.6 INSERTION DES PANNES
-- Une panne traverse deux mois
-- =====================================================

INSERT INTO panne
(id_panne, id_moto, date_debut, date_fin, description)
VALUES
(1, 1, '2026-11-10', '2026-11-12',
 'Probleme mecanique'),

(2, 2, '2026-11-28', '2026-12-03',
 'Panne moteur'),

(3, 3, '2026-12-05', '2026-12-07',
 'Probleme de freinage');


-- =====================================================
-- FIN DES DONNEES DE TEST
-- =====================================================