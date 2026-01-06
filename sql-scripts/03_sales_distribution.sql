-- ========================================
-- PARTIE 3 : RÉPARTITION DES VENTES
-- ========================================

-- KPI 8 : Répartition des ventes par catégorie de pizzas
-- Analyse du chiffre d'affaires par catégorie avec pourcentage

-- Méthode 1 : Utilisation de la fonction fenêtre OVER()
SELECT
    pizza_category AS categorie_pizza,
    ROUND(SUM(total_price), 2) AS chiffre_affaires,
    ROUND(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER(), 2) AS part_pourcentage
FROM
    pizza_sales
GROUP BY
    pizza_category;


-- Méthode 2 : Utilisation d'une sous-requête
SELECT
    pizza_category AS categorie_pizza,
    ROUND(SUM(total_price), 2) AS chiffre_affaires,
    ROUND(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS part_pourcentage
FROM
    pizza_sales
GROUP BY
    pizza_category;


-- KPI 9 : Pourcentage des ventes par taille de pizza
-- Analyse détaillée des ventes par taille (S, M, L, XL, XXL)
SELECT
    pizza_size AS taille_pizza,
    COUNT(DISTINCT order_id) AS nombre_commande,
    ROUND(SUM(total_price), 2) AS vente_totale,
    ROUND(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza_sales), 2) AS part_pourcentage
FROM
    pizza_sales
GROUP BY
    pizza_size
ORDER BY
    vente_totale DESC;
