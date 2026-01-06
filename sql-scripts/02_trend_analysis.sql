-- ========================================
-- PARTIE 2 : ANALYSE DES TENDANCES
-- Exigences en matière de graphiques
-- ========================================

-- KPI 6 : Tendance quotidienne des commandes totales
-- Analyse des commandes par jour de la semaine
SELECT
    DATENAME(DW, order_date) AS commande_journaliere,
    COUNT(DISTINCT order_id) AS commande_totale
FROM
    pizza_sales
GROUP BY
    DATENAME(DW, order_date);


-- KPI 7 : Tendance mensuelle des commandes totales
-- Analyse des commandes par mois (classées par volume décroissant)
SELECT
    DATENAME(MONTH, order_date) AS mois,
    COUNT(DISTINCT order_id) AS commande_totale
FROM
    pizza_sales
GROUP BY
    DATENAME(MONTH, order_date)
ORDER BY
    COUNT(DISTINCT order_id) DESC;
