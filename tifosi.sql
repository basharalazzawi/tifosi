-- =========================================
-- CREATION DE LA BASE DE DONNEES TIFOSI
-- =========================================

CREATE DATABASE IF NOT EXISTS tifosi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE tifosi;

-- =========================================
-- CREATION DE L'UTILISATEUR
-- =========================================

CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
    IDENTIFIED BY 'Tif0si#2025!';

GRANT ALL PRIVILEGES
    ON tifosi.*
    TO 'tifosi'@'localhost';

FLUSH PRIVILEGES;

-- =========================================
-- TABLE INGREDIENT
-- =========================================

CREATE TABLE IF NOT EXISTS ingredient (
    id_ingredient INT         AUTO_INCREMENT,
    nom           VARCHAR(50) NOT NULL,

    CONSTRAINT pk_ingredient     PRIMARY KEY (id_ingredient),
    CONSTRAINT uq_ingredient_nom UNIQUE      (nom)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE FOCACCIA
-- =========================================

CREATE TABLE IF NOT EXISTS focaccia (
    id_focaccia INT           AUTO_INCREMENT,
    nom         VARCHAR(50)   NOT NULL,
    prix        DECIMAL(5, 2) NOT NULL,

    CONSTRAINT pk_focaccia     PRIMARY KEY (id_focaccia),
    CONSTRAINT uq_focaccia_nom UNIQUE      (nom),
    CONSTRAINT ck_focaccia_prix CHECK      (prix > 0)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE CLIENT
-- =========================================

-- code_postal en VARCHAR pour conserver le zéro initial (ex : 01000)
CREATE TABLE IF NOT EXISTS client (
    id_client   INT          AUTO_INCREMENT,
    nom         VARCHAR(50)  NOT NULL,
    email       VARCHAR(150) NOT NULL,
    code_postal VARCHAR(10)  NOT NULL,

    CONSTRAINT pk_client       PRIMARY KEY (id_client),
    CONSTRAINT uq_client_email UNIQUE      (email)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE MARQUE
-- =========================================

CREATE TABLE IF NOT EXISTS marque (
    id_marque INT         AUTO_INCREMENT,
    nom       VARCHAR(50) NOT NULL,

    CONSTRAINT pk_marque     PRIMARY KEY (id_marque),
    CONSTRAINT uq_marque_nom UNIQUE      (nom)

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE BOISSON
-- =========================================

CREATE TABLE IF NOT EXISTS boisson (
    id_boisson INT         AUTO_INCREMENT,
    nom        VARCHAR(50) NOT NULL,
    id_marque  INT         NOT NULL,

    CONSTRAINT pk_boisson     PRIMARY KEY (id_boisson),
    CONSTRAINT uq_boisson_nom UNIQUE      (nom),
    CONSTRAINT fk_boisson_marque
        FOREIGN KEY (id_marque)
        REFERENCES marque (id_marque)
        ON DELETE RESTRICT   -- interdire la suppression d'une marque qui a des boissons
        ON UPDATE CASCADE

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE MENU
-- =========================================

CREATE TABLE IF NOT EXISTS menu (
    id_menu     INT           AUTO_INCREMENT,
    nom         VARCHAR(50)   NOT NULL,
    prix        DECIMAL(5, 2) NOT NULL,
    id_focaccia INT           NOT NULL,

    CONSTRAINT pk_menu          PRIMARY KEY (id_menu),
    CONSTRAINT uq_menu_nom      UNIQUE      (nom),
    CONSTRAINT uq_menu_focaccia UNIQUE      (id_focaccia),  -- 1 focaccia = 1 seul menu
    CONSTRAINT ck_menu_prix     CHECK       (prix > 0),
    CONSTRAINT fk_menu_focaccia
        FOREIGN KEY (id_focaccia)
        REFERENCES focaccia (id_focaccia)
        ON DELETE CASCADE    -- si la focaccia disparaît, le menu n'a plus de raison d'exister
        ON UPDATE CASCADE

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE COMPREND  (focaccia <-> ingredient)
-- =========================================

CREATE TABLE IF NOT EXISTS comprend (
    id_focaccia   INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite      INT NOT NULL,

    CONSTRAINT pk_comprend           PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT ck_comprend_quantite  CHECK       (quantite > 0),
    CONSTRAINT fk_comprend_focaccia
        FOREIGN KEY (id_focaccia)
        REFERENCES focaccia (id_focaccia)
        ON DELETE CASCADE    -- supprimer la composition quand la focaccia est supprimée
        ON UPDATE CASCADE,
    CONSTRAINT fk_comprend_ingredient
        FOREIGN KEY (id_ingredient)
        REFERENCES ingredient (id_ingredient)
        ON DELETE RESTRICT   -- interdire la suppression d'un ingrédient utilisé dans une recette
        ON UPDATE CASCADE

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE CONTIENT  (menu <-> boisson)
-- =========================================

CREATE TABLE IF NOT EXISTS contient (
    id_menu    INT NOT NULL,
    id_boisson INT NOT NULL,

    CONSTRAINT pk_contient PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT fk_contient_menu
        FOREIGN KEY (id_menu)
        REFERENCES menu (id_menu)
        ON DELETE CASCADE    -- supprimer les associations quand le menu est supprimé
        ON UPDATE CASCADE,
    CONSTRAINT fk_contient_boisson
        FOREIGN KEY (id_boisson)
        REFERENCES boisson (id_boisson)
        ON DELETE RESTRICT   -- interdire la suppression d'une boisson présente dans un menu
        ON UPDATE CASCADE

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

-- =========================================
-- TABLE ACHETE  (client <-> menu)
-- =========================================

CREATE TABLE IF NOT EXISTS achete (
    id_client  INT  NOT NULL,
    id_menu    INT  NOT NULL,
    date_achat DATE NOT NULL,

    CONSTRAINT pk_achete PRIMARY KEY (id_client, id_menu, date_achat),
    CONSTRAINT fk_achete_client
        FOREIGN KEY (id_client)
        REFERENCES client (id_client)
        ON DELETE CASCADE    -- supprimer l'historique si le client est supprimé (RGPD)
        ON UPDATE CASCADE,
    CONSTRAINT fk_achete_menu
        FOREIGN KEY (id_menu)
        REFERENCES menu (id_menu)
        ON DELETE RESTRICT   -- conserver l'historique : interdire la suppression d'un menu acheté
        ON UPDATE CASCADE

) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;
