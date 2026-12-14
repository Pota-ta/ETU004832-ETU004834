-- =====================================================
-- PROJET : COOPERATIVE DE LIVRAISON A MOTO
-- CREATION DES TABLES
-- SGBD : MYSQL
-- =====================================================

CREATE DATABASE IF NOT EXISTS cooperative_moto
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE cooperative_moto;


-- =====================================================
-- 1. TABLE MOTO
-- =====================================================

CREATE TABLE IF NOT EXISTS moto (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    marque VARCHAR(100) NOT NULL,
    modele VARCHAR(100) NOT NULL,
    immatriculation VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;


-- =====================================================
-- 2. TABLE LIVREUR
-- =====================================================

CREATE TABLE IF NOT EXISTS livreur (
    id_livreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    contact VARCHAR(30)
) ENGINE=InnoDB;


-- =====================================================
-- 3. TABLE DEPOT
-- =====================================================

CREATE TABLE IF NOT EXISTS depot (
    id_depot INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255)
) ENGINE=InnoDB;


-- =====================================================
-- 4. TABLE ZONE
-- =====================================================

CREATE TABLE IF NOT EXISTS zone (
    id_zone INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;


-- =====================================================
-- 5. DISTANCE ENTRE DEPOT ET ZONE
-- La distance correspond a un aller simple.
-- =====================================================

CREATE TABLE IF NOT EXISTS distance_depot_zone (
    id_distance INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,
    CONSTRAINT fk_distance_depot
    FOREIGN KEY (id_depot)
    REFERENCES depot(id_depot),
    CONSTRAINT fk_distance_zone
    FOREIGN KEY (id_zone)
    REFERENCES zone(id_zone),
    CONSTRAINT unique_depot_zone
    UNIQUE (id_depot, id_zone),
    CONSTRAINT check_distance
    CHECK (distance_km > 0)
) ENGINE=InnoDB;


-- =====================================================
-- 6. TABLE TOURNEE
-- Chaque tournee conserve le livreur et la moto utilises.
-- =====================================================

CREATE TABLE IF NOT EXISTS tournee (
    id_tournee INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    montant_carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_tournee_moto
    FOREIGN KEY (id_moto)
    REFERENCES moto(id_moto),
    CONSTRAINT fk_tournee_livreur
    FOREIGN KEY (id_livreur)
    REFERENCES livreur(id_livreur),
    CONSTRAINT fk_tournee_depot
    FOREIGN KEY (id_depot)
    REFERENCES depot(id_depot),
    CONSTRAINT fk_tournee_zone
    FOREIGN KEY (id_zone)
    REFERENCES zone(id_zone),
    CONSTRAINT check_dates_tournee
    CHECK (date_fin > date_debut),
    CONSTRAINT check_recette
    CHECK (recette >= 0),
    CONSTRAINT check_carburant
    CHECK (montant_carburant >= 0)
) ENGINE=InnoDB;


-- =====================================================
-- 7. TABLE PANNE
-- Enregistre les periodes d'indisponibilite des motos.
-- =====================================================

CREATE TABLE IF NOT EXISTS panne (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    description TEXT,
    CONSTRAINT fk_panne_moto
    FOREIGN KEY (id_moto)
    REFERENCES moto(id_moto),
    CONSTRAINT check_dates_panne
    CHECK (date_fin >= date_debut)
) ENGINE=InnoDB;


-- =====================================================
-- 8. VERSEMENT MINIMUM PAR MOTO
-- La date permet de conserver l'historique.
-- =====================================================

CREATE TABLE IF NOT EXISTS versement_minimum (
    id_versement INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    montant_minimum DECIMAL(12,2) NOT NULL,
    date_effet DATE NOT NULL,
    CONSTRAINT fk_minimum_moto
    FOREIGN KEY (id_moto)
    REFERENCES moto(id_moto),
    CONSTRAINT check_montant_minimum
    CHECK (montant_minimum >= 0),
    CONSTRAINT unique_minimum_moto_date
    UNIQUE (id_moto, date_effet)
) ENGINE=InnoDB;


-- =====================================================
-- 9. HISTORIQUE DES TAUX DE SALAIRE
-- Les taux sont stockes sous forme de pourcentage.
-- Exemple : 25 signifie 25 %.
-- =====================================================

CREATE TABLE IF NOT EXISTS parametre_salaire (
    id_parametre INT AUTO_INCREMENT PRIMARY KEY,
    taux_normal DECIMAL(5,2) NOT NULL,
    taux_reduit DECIMAL(5,2) NOT NULL,
    date_effet DATE NOT NULL,
    CONSTRAINT check_taux_normal
    CHECK (taux_normal >= 0 AND taux_normal <= 100),
    CONSTRAINT check_taux_reduit
    CHECK (taux_reduit >= 0 AND taux_reduit <= 100),
    CONSTRAINT unique_date_parametre
    UNIQUE (date_effet)
) ENGINE=InnoDB;


-- =====================================================
-- 10. HISTORIQUE DES SALAIRES JOURNALIERS
-- On conserve le taux utilise lors du calcul.
-- Une modification future des taux ne change pas
-- les anciens salaires.
-- =====================================================

CREATE TABLE IF NOT EXISTS salaire_journalier (
    id_salaire INT AUTO_INCREMENT PRIMARY KEY,
    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    date_salaire DATE NOT NULL,
    versement_journalier DECIMAL(12,2) NOT NULL,
    montant_minimum DECIMAL(12,2) NOT NULL,
    taux_applique DECIMAL(5,2) NOT NULL,
    montant_salaire DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_salaire_livreur
    FOREIGN KEY (id_livreur)
    REFERENCES livreur(id_livreur),
    CONSTRAINT fk_salaire_moto
    FOREIGN KEY (id_moto)
    REFERENCES moto(id_moto),
    CONSTRAINT unique_salaire_livreur_date
    UNIQUE (id_livreur, id_moto, date_salaire)
) ENGINE=InnoDB;


-- =====================================================
-- FIN DE LA CREATION DES TABLES
-- =====================================================