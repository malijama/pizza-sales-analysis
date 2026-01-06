-- ========================================
-- PARTIE 4 : ANALYSE TOP/BOTTOM PERFORMERS
-- ========================================

-- KPI 10 : Top 5 des meilleures pizzas par chiffre d'affaires
-- Identifie les pizzas les plus rentables
SELECT
    TOP 5 pizza_name AS nom_pizza,
    ROUND(SUM(total_price), 2) AS vente_totale
FROM
    pizza_sales
GROUP BY
    pizza_name
ORDER BY
    vente_totale DESC;


-- KPI 11 : Bottom 5 des pizzas les moins vendues par quantité
-- Identifie les pizzas les moins populaires en termes de quantité
SELECT
    TOP 5 pizza_name AS nom_pizza,
    ROUND(SUM(quantity), 2) AS quantite_totale
FROM
    pizza_sales
GROUP BY
    pizza_name
ORDER BY
    quantite_totale ASC;
