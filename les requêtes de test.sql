USE tifosi;

-- =========================================================
-- REQUETE 1 — Liste des noms des focaccias
--             par ordre alphabétique croissant
-- =========================================================
-- But : Afficher uniquement les noms des focaccias triés
--       de A à Z.

SELECT nom FROM focaccia ORDER BY nom ASC;

-- Résultat attendu :
-- Les 8 noms de focaccias dans l'ordre alphabétique croissant.

-- Résultat obtenu :
-- americaine
-- emmentalaccia
-- gorgonzollaccia
-- hawaienne
-- mozaccia
-- paysanne
-- raclaccia
-- tradizione

-- Commentaire :
-- Aucun écart. Les 8 focaccias sont bien affichées dans
-- l'ordre alphabétique.

-- =========================================================
-- REQUETE 2 — Nombre total d'ingrédients
-- =========================================================
-- But : Compter le nombre total d'ingrédients enregistrés
--       dans la base, utilisés ou non dans une recette.

SELECT COUNT(*) AS nombre_ingredients FROM ingredient;

-- Résultat attendu :
-- 25

-- Résultat obtenu :
-- 25

-- Commentaire :
-- Aucun écart. Les 25 ingrédients sont bien comptabilisés,
-- y compris le Salami et la Tomate cerise qui ne sont
-- affectés à aucune focaccia.

-- =========================================================
-- REQUETE 3 — Prix moyen des focaccias
-- =========================================================
-- But : Calculer le prix moyen de l'ensemble des focaccias
--       de la carte.

SELECT AVG(prix) AS prix_moyen FROM focaccia;

-- Résultat attendu :
-- 10.375000
-- Calcul : (9.80 + 10.80 + 8.90 + 9.80 + 8.90
--           + 11.20 + 10.80 + 12.80) / 8 = 83.00 / 8

-- Résultat obtenu :
-- 10.375000

-- Commentaire :
-- Aucun écart. La moyenne est calculée sur les 8 focaccias.

-- =========================================================
-- REQUETE 4 — Liste des boissons avec leur marque,
--             triée par nom de boisson
-- =========================================================
-- But : Afficher chaque boisson accompagnée du nom de sa
--       marque, dans l'ordre alphabétique des boissons.
--       Utilise une jointure entre boisson et marque.

SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
    JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;

-- Résultat attendu :
-- Chaque boisson associée à sa marque, de A à Z.

-- Résultat obtenu :
-- Capri-sun                 | coca-cola
-- coca-cola original        | coca-cola
-- coca-cola zero            | coca-cola
-- Eau de source             | cristalline
-- fanta citron              | coca-cola
-- fanta orange              | coca-cola
-- Lipton Peach              | pepsico
-- Lipton zéro citron        | pepsico
-- Monster energy ultra blue | monster
-- Monster energy ultra gold | monster
-- Pepsi                     | pepsico
-- Pepsi Max Zéro            | pepsico

-- Commentaire :
-- Aucun écart. Les 12 boissons sont affichées avec leur
-- marque dans le bon ordre alphabétique.

-- =========================================================
-- REQUETE 5 — Liste des ingrédients pour une Raclaccia
-- =========================================================
-- But : Afficher tous les ingrédients qui composent la
--       focaccia nommée "raclaccia".
--       Nécessite une double jointure : ingredient → comprend
--       → focaccia.

SELECT i.nom AS ingredient
FROM
    ingredient i
    JOIN comprend c ON i.id_ingredient = c.id_ingredient
    JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE
    f.nom = 'raclaccia'
ORDER BY i.nom ASC;

-- Résultat attendu :
-- Les 7 ingrédients de la Raclaccia, triés alphabétiquement.

-- Résultat obtenu :
-- Ail
-- Base Tomate
-- Champignons
-- Cresson
-- Parmesan
-- Poivre
-- Raclette

-- Commentaire :
-- Aucun écart. La Raclaccia contient 7 ingrédients et utilise
-- une Base Tomate (contrairement à l'ancienne version qui
-- utilisait une Base crème). La comparaison WHERE f.nom = 'raclaccia'
-- fonctionne car MySQL est insensible à la casse par défaut
-- (collation utf8mb4_unicode_ci).

-- =========================================================
-- REQUETE 6 — Nom et nombre d'ingrédients pour chaque
--             focaccia
-- =========================================================
-- But : Afficher chaque focaccia avec le nombre total
--       d'ingrédients qui la composent.
--       Utilise un GROUP BY après jointure avec comprend.

SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
    JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY
    f.id_focaccia,
    f.nom
ORDER BY f.nom ASC;

-- Résultat attendu :
-- Chaque focaccia avec son nombre d'ingrédients.

-- Résultat obtenu :
-- americaine      |  8
-- emmentalaccia   |  7
-- gorgonzollaccia |  7
-- hawaienne       |  9
-- mozaccia        | 10
-- paysanne        | 12
-- raclaccia       |  7
-- tradizione      |  9

-- Commentaire :
-- Aucun écart. Le JOIN interne exclut les focaccias sans
-- ingrédient, mais toutes les 8 sont bien représentées.
-- La Paysanne est la plus riche avec 12 ingrédients,
-- suivie de la Mozaccia (10). Le GROUP BY porte sur
-- id_focaccia ET nom pour être conforme au mode strict
-- de MySQL (ONLY_FULL_GROUP_BY).

-- =========================================================
-- REQUETE 7 — Focaccia qui a le plus d'ingrédients
-- =========================================================
-- But : Identifier la focaccia dont la composition est la
--       plus riche, en affichant son nom et son nombre
--       d'ingrédients.

SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
    JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY
    f.id_focaccia,
    f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;

-- Résultat attendu :
-- La focaccia avec le plus grand nombre d'ingrédients.

-- Résultat obtenu :
-- paysanne | 12

-- Commentaire :
-- Aucun écart. La Paysanne arrive seule en tête avec 12
-- =========================================================
-- REQUETE 8 — Liste des focaccias qui contiennent de l'ail
-- =========================================================
-- But : Afficher les focaccias dont la composition inclut
--       l'ingrédient "Ail".

SELECT DISTINCT
    f.nom
FROM
    focaccia f
    JOIN comprend c ON f.id_focaccia = c.id_focaccia
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE
    i.nom = 'Ail'
ORDER BY f.nom ASC;

-- Résultat attendu :
-- Les focaccias utilisant l'ail parmi leurs ingrédients.

-- Résultat obtenu :
-- gorgonzollaccia
-- mozaccia
-- paysanne
-- raclaccia

-- Commentaire :
-- Aucun écart. L'Ail est présent dans 4 focaccias sur 8 :
-- la Gorgonzollaccia, la Mozaccia, la Paysanne et la Raclaccia.

-- =========================================================
-- REQUETE 9 — Liste des ingrédients inutilisés
-- =========================================================
-- But : Afficher les ingrédients présents dans la base mais
--       non associés à aucune focaccia.
--       Utilise un LEFT JOIN et filtre sur les lignes sans
--       correspondance (IS NULL).

SELECT i.nom AS ingredient
FROM ingredient i
    LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE
    c.id_focaccia IS NULL
ORDER BY i.nom ASC;

-- Résultat attendu :
-- Les ingrédients enregistrés mais inutilisés dans les recettes.

-- Résultat obtenu :
-- Salami
-- Tomate cerise

-- Commentaire :
-- Aucun écart. Seuls 2 ingrédients sur 25 ne sont affectés
-- à aucune focaccia : le Salami et la Tomate cerise.
-- L'Artichaut et le Chèvre, autrefois inutilisés, sont
-- maintenant employés dans la Mozaccia et la Paysanne.
-- Ces ingrédients restent disponibles pour de futures recettes.

-- =========================================================
-- REQUETE 10 — Liste des focaccias sans champignons
-- =========================================================
-- But : Afficher les focaccias dont la composition n'inclut
--       PAS l'ingrédient "Champignons".
--       Utilise une sous-requête avec NOT IN.

SELECT nom
FROM focaccia
WHERE
    id_focaccia NOT IN(
        SELECT c.id_focaccia
        FROM comprend c
            JOIN ingredient i ON c.id_ingredient = i.id_ingredient
        WHERE
            i.nom = 'Champignons'
    )
ORDER BY nom ASC;

-- Résultat attendu :
-- Toutes les focaccias sauf celles contenant des Champignons.

-- Résultat obtenu :
-- americaine
-- hawaienne

-- Commentaire :
-- Aucun écart. Les Champignons sont présents dans 6 focaccias
-- sur 8 (Mozaccia, Gorgonzollaccia, Raclaccia, Emmentalaccia,
-- Tradizione, Paysanne). Seules l'Américaine et l'Hawaïenne
-- n'en contiennent pas.
