-- ========================================
-- ANALYSE DES VENTES DE PIZZAS
-- Base de données: Pizza_DB
-- Serveur: localhost (SQL Server 17.0.1000.7)
-- ========================================

-- ========================================
-- PARTIE 1 : INDICATEURS CLÉS DE PERFORMANCE (KPI)
-- ========================================

-- KPI 1 : Chiffre d'affaire total
-- Calcule le revenu total généré par toutes les ventes de pizzas
SELECT
    ROUND(SUM(total_price), 2) AS chiffre_affaire_total
FROM
    pizza_sales;


-- KPI 2 : Valeur moyenne par commande
-- Calcule le montant moyen dépensé par commande
SELECT
    ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS moyenne_par_commande
FROM
    pizza_sales;


-- KPI 3 : Nombre total de pizzas vendues
-- Compte le nombre total de pizzas vendues (toutes commandes confondues)
SELECT
    SUM(quantity) AS total_ventes
FROM
    pizza_sales;


-- KPI 4 : Nombre total de commandes
-- Compte le nombre total de commandes distinctes
SELECT
    COUNT(DISTINCT order_id) AS total_commandes
FROM
    pizza_sales;


-- KPI 5 : Nombre moyen de pizzas par commande
-- Calcule combien de pizzas sont commandées en moyenne par commande
SELECT
    SUM(quantity) / COUNT(DISTINCT order_id) AS nb_pizza_par_commande
FROM
    pizza_sales;
