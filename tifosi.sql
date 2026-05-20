-- =========================================
-- CREATION DE LA BASE DE DONNEES TIFOSI
-- =========================================

CREATE DATABASE IF NOT EXISTS tifosi;
USE tifosi;

-- =========================================
-- CREATION DE L'UTILISATEUR
-- =========================================

CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
IDENTIFIED BY 'motdepasse123';

GRANT ALL PRIVILEGES
ON tifosi.*
TO 'tifosi'@'localhost';

FLUSH PRIVILEGES;

-- =========================================
-- TABLE INGREDIENT
-- =========================================

CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
);

-- =========================================
-- TABLE FOCACCIA
-- =========================================

CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL CHECK (prix > 0)
);

-- =========================================
-- TABLE CLIENT
-- =========================================

CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    code_postal VARCHAR(10) NOT NULL
);

-- =========================================
-- TABLE MARQUE
-- =========================================

CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
);

-- =========================================
-- TABLE BOISSON
-- =========================================

CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE,
    id_marque INT NOT NULL,

    CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque)
    REFERENCES marque(id_marque)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- =========================================
-- TABLE MENU
-- =========================================

CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL CHECK (prix > 0),
    id_focaccia INT NOT NULL UNIQUE,

    CONSTRAINT fk_menu_focaccia
    FOREIGN KEY (id_focaccia)
    REFERENCES focaccia(id_focaccia)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- =========================================
-- TABLE COMPREND
-- =========================================

CREATE TABLE comprend (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite > 0),

    PRIMARY KEY (id_focaccia, id_ingredient),

    CONSTRAINT fk_comprend_focaccia
    FOREIGN KEY (id_focaccia)
    REFERENCES focaccia(id_focaccia)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_comprend_ingredient
    FOREIGN KEY (id_ingredient)
    REFERENCES ingredient(id_ingredient)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- =========================================
-- TABLE CONTIENT
-- =========================================

CREATE TABLE contient (
    id_menu INT NOT NULL,
    id_boisson INT NOT NULL,

    PRIMARY KEY (id_menu, id_boisson),

    CONSTRAINT fk_contient_menu
    FOREIGN KEY (id_menu)
    REFERENCES menu(id_menu)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_contient_boisson
    FOREIGN KEY (id_boisson)
    REFERENCES boisson(id_boisson)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

-- =========================================
-- TABLE ACHETE
-- =========================================

CREATE TABLE achete (
    id_client INT NOT NULL,
    id_menu INT NOT NULL,
    date_achat DATE NOT NULL,

    PRIMARY KEY (id_client, id_menu, date_achat),

    CONSTRAINT fk_achete_client
    FOREIGN KEY (id_client)
    REFERENCES client(id_client)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_achete_menu
    FOREIGN KEY (id_menu)
    REFERENCES menu(id_menu)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE appartient (
    id_boisson INT,
    id_marque INT,
    PRIMARY KEY (id_boisson, id_marque),
    FOREIGN KEY (id_boisson) REFERENCES boisson (id_boisson),
    FOREIGN KEY (id_marque) REFERENCES marque (id_marque)
);