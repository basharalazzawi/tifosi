-- =========================================
-- PEUPLEMENT DE LA BASE DE DONNEES TIFOSI
-- =========================================

USE tifosi;

-- =========================================
-- MARQUES (4)
-- =========================================

INSERT INTO
    marque (nom)
VALUES ('coca-cola'), -- id 1
    ('pepsico'),      -- id 2
    ('cristalline'),  -- id 3
    ('monster');      -- id 4

-- =========================================
-- BOISSONS (12)
-- id_marque : 1=coca-cola, 2=pepsico, 3=cristalline, 4=monster
-- =========================================

INSERT INTO
    boisson (nom, id_marque)
VALUES ('Capri-sun',                1),  -- id  1
    ('coca-cola original',          1),  -- id  2
    ('coca-cola zero',              1),  -- id  3
    ('Eau de source',               3),  -- id  4
    ('fanta citron',                1),  -- id  5
    ('fanta orange',                1),  -- id  6
    ('Lipton Peach',                2),  -- id  7
    ('Lipton zéro citron',          2),  -- id  8
    ('Monster energy ultra blue',   4),  -- id  9
    ('Monster energy ultra gold',   4),  -- id 10
    ('Pepsi',                       2),  -- id 11
    ('Pepsi Max Zéro',              2);  -- id 12

-- =========================================
-- INGREDIENTS (25)
-- =========================================

INSERT INTO
    ingredient (nom)
VALUES ('Ail'),            -- id  1
    ('Ananas'),            -- id  2
    ('Artichaut'),         -- id  3
    ('Bacon'),             -- id  4
    ('Base crème'),        -- id  5
    ('Base Tomate'),       -- id  6
    ('Champignons'),       -- id  7
    ('Chèvre'),            -- id  8
    ('Cresson'),           -- id  9
    ('Emmental'),          -- id 10
    ('Gorgonzola'),        -- id 11
    ('Jambon cuit'),       -- id 12
    ('Jambon fumé'),       -- id 13
    ('Mozarella'),         -- id 14
    ('Oeuf'),              -- id 15
    ('Oignon'),            -- id 16
    ('Olive noire'),       -- id 17
    ('Olive verte'),       -- id 18
    ('Parmesan'),          -- id 19
    ('Piment'),            -- id 20
    ('Poivre'),            -- id 21
    ('Pomme de terre'),    -- id 22
    ('Raclette'),          -- id 23
    ('Salami'),            -- id 24  (non utilisé)
    ('Tomate cerise');     -- id 25  (non utilisé)

-- =========================================
-- FOCACCIAS (8)
-- Insérées dans l'ordre de l'image (id 1 à 8)
-- =========================================

INSERT INTO
    focaccia (nom, prix)
VALUES ('mozaccia',        9.80),   -- id 1
    ('gorgonzollaccia',   10.80),   -- id 2
    ('raclaccia',          8.90),   -- id 3
    ('emmentalaccia',      9.80),   -- id 4
    ('tradizione',         8.90),   -- id 5
    ('hawaienne',         11.20),   -- id 6
    ('americaine',        10.80),   -- id 7
    ('paysanne',          12.80);   -- id 8

-- =========================================
-- COMPOSITIONS (COMPREND)
-- Quantités en grammes, conformément à l'image.
-- Quantités standard : Ail=2  Ananas=40  Artichaut=20  Bacon=80
--   Base crème=200  Base Tomate=200  Champignons=40  Chèvre=50
--   Cresson=20  Emmental=50  Gorgonzola=50  Jambon cuit=80
--   Jambon fumé=80  Mozarella=50  Oeuf=50  Oignon=20
--   Olive noire=20  Olive verte=20  Parmesan=50  Piment=2
--   Poivre=1  Pomme de terre=80  Raclette=50
-- Quantités exceptionnelles notées en gras dans l'image :
--   Tradizione   → Champignons=80, Olive noire=10, Olive verte=10
--   Américaine   → Pomme de terre=40
-- ---------------------------------------------------------
-- Focaccias : mozaccia=1  gorgonzollaccia=2  raclaccia=3  emmentalaccia=4
--             tradizione=5  hawaienne=6  americaine=7  paysanne=8
-- Ingrédients : Ail=1 Ananas=2 Artichaut=3 Bacon=4 Base crème=5
--   Base Tomate=6 Champignons=7 Chèvre=8 Cresson=9 Emmental=10
--   Gorgonzola=11 Jambon cuit=12 Jambon fumé=13 Mozarella=14 Oeuf=15
--   Oignon=16 Olive noire=17 Olive verte=18 Parmesan=19 Piment=20
--   Poivre=21 Pomme de terre=22 Raclette=23 Salami=24 Tomate cerise=25
-- =========================================

-- mozaccia (10 ingrédients)
-- Base Tomate, Mozarella, Cresson, Jambon fumé, Ail,
-- Artichaut, Champignons, Parmesan, Poivre, Olive noire
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (1,  6, 200),   -- Base Tomate
       (1, 14,  50),   -- Mozarella
       (1,  9,  20),   -- Cresson
       (1, 13,  80),   -- Jambon fumé
       (1,  1,   2),   -- Ail
       (1,  3,  20),   -- Artichaut
       (1,  7,  40),   -- Champignons
       (1, 19,  50),   -- Parmesan
       (1, 21,   1),   -- Poivre
       (1, 17,  20);   -- Olive noire

-- gorgonzollaccia (7 ingrédients)
-- Base Tomate, Gorgonzola, Ail, Champignons, Parmesan, Poivre, Olive noire
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (2,  6, 200),   -- Base Tomate
       (2, 11,  50),   -- Gorgonzola
       (2,  1,   2),   -- Ail
       (2,  7,  40),   -- Champignons
       (2, 19,  50),   -- Parmesan
       (2, 21,   1),   -- Poivre
       (2, 17,  20);   -- Olive noire

-- raclaccia (7 ingrédients)
-- Base Tomate, Raclette, Cresson, Ail, Champignons, Parmesan, Poivre
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (3,  6, 200),   -- Base Tomate
       (3, 23,  50),   -- Raclette
       (3,  9,  20),   -- Cresson
       (3,  1,   2),   -- Ail
       (3,  7,  40),   -- Champignons
       (3, 19,  50),   -- Parmesan
       (3, 21,   1);   -- Poivre

-- emmentalaccia (7 ingrédients)
-- Base crème, Emmental, Cresson, Champignons, Parmesan, Poivre, Oignon
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (4,  5, 200),   -- Base crème
       (4, 10,  50),   -- Emmental
       (4,  9,  20),   -- Cresson
       (4,  7,  40),   -- Champignons
       (4, 19,  50),   -- Parmesan
       (4, 21,   1),   -- Poivre
       (4, 16,  20);   -- Oignon

-- tradizione (9 ingrédients)
-- Base Tomate, Mozarella, Cresson, Jambon cuit,
-- Champignons(80), Parmesan, Poivre, Olive noire(10), Olive verte(10)
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (5,  6, 200),   -- Base Tomate
       (5, 14,  50),   -- Mozarella
       (5,  9,  20),   -- Cresson
       (5, 12,  80),   -- Jambon cuit
       (5,  7,  80),   -- Champignons (quantité exceptionnelle : 80 g)
       (5, 19,  50),   -- Parmesan
       (5, 21,   1),   -- Poivre
       (5, 17,  10),   -- Olive noire  (quantité exceptionnelle : 10 g)
       (5, 18,  10);   -- Olive verte  (quantité exceptionnelle : 10 g)

-- hawaienne (9 ingrédients)
-- Base Tomate, Mozarella, Cresson, Bacon, Ananas, Piment, Parmesan, Poivre, Olive noire
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (6,  6, 200),   -- Base Tomate
       (6, 14,  50),   -- Mozarella
       (6,  9,  20),   -- Cresson
       (6,  4,  80),   -- Bacon
       (6,  2,  40),   -- Ananas
       (6, 20,   2),   -- Piment
       (6, 19,  50),   -- Parmesan
       (6, 21,   1),   -- Poivre
       (6, 17,  20);   -- Olive noire

-- americaine (8 ingrédients)
-- Base Tomate, Mozarella, Cresson, Bacon, Pomme de terre(40), Parmesan, Poivre, Olive noire
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (7,  6, 200),   -- Base Tomate
       (7, 14,  50),   -- Mozarella
       (7,  9,  20),   -- Cresson
       (7,  4,  80),   -- Bacon
       (7, 22,  40),   -- Pomme de terre (quantité exceptionnelle : 40 g)
       (7, 19,  50),   -- Parmesan
       (7, 21,   1),   -- Poivre
       (7, 17,  20);   -- Olive noire

-- paysanne (12 ingrédients)
-- Base crème, Chèvre, Cresson, Pomme de terre, Jambon fumé, Ail,
-- Artichaut, Champignons, Parmesan, Poivre, Olive noire, Oeuf
INSERT INTO comprend (id_focaccia, id_ingredient, quantite)
VALUES (8,  5, 200),   -- Base crème
       (8,  8,  50),   -- Chèvre
       (8,  9,  20),   -- Cresson
       (8, 22,  80),   -- Pomme de terre
       (8, 13,  80),   -- Jambon fumé
       (8,  1,   2),   -- Ail
       (8,  3,  20),   -- Artichaut
       (8,  7,  40),   -- Champignons
       (8, 19,  50),   -- Parmesan
       (8, 21,   1),   -- Poivre
       (8, 17,  20),   -- Olive noire
       (8, 15,  50);   -- Oeuf

-- =========================================
-- MENUS (8)
-- Prix = prix focaccia + 4,00 €
-- id_focaccia : 1=mozaccia 2=gorgonzollaccia 3=raclaccia 4=emmentalaccia
--               5=tradizione 6=hawaienne 7=americaine 8=paysanne
-- =========================================

INSERT INTO
    menu (nom, prix, id_focaccia)
VALUES ('Menu Mozaccia',       13.80, 1),
    ('Menu Gorgonzollaccia',   14.80, 2),
    ('Menu Raclaccia',         12.90, 3),
    ('Menu Emmentalaccia',     13.80, 4),
    ('Menu Tradizione',        12.90, 5),
    ('Menu Hawaienne',         15.20, 6),
    ('Menu Americaine',        14.80, 7),
    ('Menu Paysanne',          16.80, 8);

-- =========================================
-- CLIENTS (6)
-- =========================================

INSERT INTO
    client (nom, email, code_postal)
VALUES ('Alice Martin',    'alice.martin@email.fr',    '75001'),
    ('Bruno Rossi',        'bruno.rossi@email.fr',     '69002'),
    ('Camille Dupont',     'camille.dupont@email.fr',  '13001'),
    ('David Leroy',        'david.leroy@email.fr',     '33000'),
    ('Emma Bernard',       'emma.bernard@email.fr',    '31000'),
    ('François Moreau',    'francois.moreau@email.fr', '59000');

-- =========================================
-- CONTIENT (menus <-> boissons)
-- Menus   : 1=Mozaccia 2=Gorgonzollaccia 3=Raclaccia 4=Emmentalaccia
--           5=Tradizione 6=Hawaienne 7=Americaine 8=Paysanne
-- Boissons : 1=Capri-sun 2=coca-cola original 3=coca-cola zero
--            4=Eau de source 5=fanta citron 6=fanta orange
--            7=Lipton Peach 8=Lipton zéro citron 9=Monster ultra blue
--            10=Monster ultra gold 11=Pepsi 12=Pepsi Max Zéro
-- =========================================

INSERT INTO
    contient (id_menu, id_boisson)
VALUES (1,  2),   -- Mozaccia        : coca-cola original
    (1,  4),      -- Mozaccia        : Eau de source
    (1, 12),      -- Mozaccia        : Pepsi Max Zéro
    (2,  9),      -- Gorgonzollaccia : Monster ultra blue
    (2, 10),      -- Gorgonzollaccia : Monster ultra gold
    (2,  4),      -- Gorgonzollaccia : Eau de source
    (3,  9),      -- Raclaccia       : Monster ultra blue
    (3,  3),      -- Raclaccia       : coca-cola zero
    (3,  4),      -- Raclaccia       : Eau de source
    (4,  7),      -- Emmentalaccia   : Lipton Peach
    (4,  8),      -- Emmentalaccia   : Lipton zéro citron
    (4,  4),      -- Emmentalaccia   : Eau de source
    (5,  2),      -- Tradizione      : coca-cola original
    (5,  8),      -- Tradizione      : Lipton zéro citron
    (5,  4),      -- Tradizione      : Eau de source
    (6,  1),      -- Hawaienne       : Capri-sun
    (6,  5),      -- Hawaienne       : fanta citron
    (6,  6),      -- Hawaienne       : fanta orange
    (7,  2),      -- Americaine      : coca-cola original
    (7,  3),      -- Americaine      : coca-cola zero
    (7, 11),      -- Americaine      : Pepsi
    (8,  7),      -- Paysanne        : Lipton Peach
    (8, 11),      -- Paysanne        : Pepsi
    (8,  4);      -- Paysanne        : Eau de source

-- =========================================
-- ACHETE (clients <-> menus avec date)
-- Clients : 1=Alice 2=Bruno 3=Camille 4=David 5=Emma 6=François
-- Menus   : 1=Mozaccia 2=Gorgonzollaccia 3=Raclaccia 4=Emmentalaccia
--           5=Tradizione 6=Hawaienne 7=Americaine 8=Paysanne
-- =========================================

INSERT INTO
    achete (id_client, id_menu, date_achat)
VALUES (1, 7, '2025-01-10'),   -- Alice    → Americaine
    (1, 1, '2025-02-14'),      -- Alice    → Mozaccia
    (2, 2, '2025-01-15'),      -- Bruno    → Gorgonzollaccia
    (2, 3, '2025-03-02'),      -- Bruno    → Raclaccia
    (3, 4, '2025-01-20'),      -- Camille  → Emmentalaccia
    (3, 8, '2025-02-28'),      -- Camille  → Paysanne
    (4, 6, '2025-02-05'),      -- David    → Hawaienne
    (4, 5, '2025-03-10'),      -- David    → Tradizione
    (5, 7, '2025-01-25'),      -- Emma     → Americaine
    (5, 2, '2025-02-18'),      -- Emma     → Gorgonzollaccia
    (5, 3, '2025-03-15'),      -- Emma     → Raclaccia
    (6, 4, '2025-01-30'),      -- François → Emmentalaccia
    (6, 1, '2025-02-20'),      -- François → Mozaccia
    (6, 8, '2025-03-05'),      -- François → Paysanne
    (1, 5, '2025-03-20'),      -- Alice    → Tradizione
    (2, 6, '2025-03-25'),      -- Bruno    → Hawaienne
    (3, 7, '2025-04-01'),      -- Camille  → Americaine
    (4, 2, '2025-04-08'),      -- David    → Gorgonzollaccia
    (5, 8, '2025-04-12'),      -- Emma     → Paysanne
    (6, 3, '2025-04-18');      -- François → Raclaccia
