# 🍕 Analyse des Ventes de Pizzas

Projet d'analyse des données de vente de pizzas utilisant SQL Server et Power BI pour générer des insights business.

## 📋 Table des matières

- [Aperçu du projet](#aperçu-du-projet)
- [Technologies utilisées](#technologies-utilisées)
- [Structure de la base de données](#structure-de-la-base-de-données)
- [KPI et analyses](#kpi-et-analyses)
- [Configuration](#configuration)
- [Utilisation](#utilisation)
- [Résultats](#résultats)

## 🎯 Aperçu du projet

Ce projet analyse les données de ventes d'une pizzeria pour identifier les tendances, les performances des produits et générer des indicateurs clés de performance (KPI) pour la prise de décision business.

### Objectifs

- Calculer les métriques clés de performance des ventes
- Identifier les tendances temporelles (quotidiennes et mensuelles)
- Analyser la répartition des ventes par catégorie et taille
- Identifier les produits les plus et moins performants

## 🛠 Technologies utilisées

- **Base de données** : Microsoft SQL Server 17.0.1000.7
- **Serveur** : localhost (MOHAMED54FE)
- **Base de données** : Pizza_DB
- **Visualisation** : Microsoft Power BI
- **Langage** : SQL (T-SQL)

## 🗄 Structure de la base de données

### Table principale : `pizza_sales`

La table contient les champs suivants :
- `order_id` : Identifiant unique de la commande
- `order_date` : Date de la commande
- `pizza_name` : Nom de la pizza
- `pizza_category` : Catégorie de la pizza
- `pizza_size` : Taille de la pizza (S, M, L, XL, XXL)
- `quantity` : Quantité commandée
- `total_price` : Prix total de la ligne de commande

## 📊 KPI et analyses

### Partie 1 : Indicateurs Clés de Performance (KPI)

Les scripts dans `sql-scripts/01_kpi_analysis.sql` calculent :

1. **Chiffre d'affaire total** : Revenu total généré
2. **Valeur moyenne par commande** : Montant moyen dépensé par commande
3. **Nombre total de pizzas vendues** : Volume total des ventes
4. **Nombre total de commandes** : Nombre de transactions
5. **Nombre moyen de pizzas par commande** : Taille moyenne du panier

### Partie 2 : Analyse des tendances

Les scripts dans `sql-scripts/02_trend_analysis.sql` analysent :

6. **Tendance quotidienne** : Répartition des commandes par jour de la semaine
7. **Tendance mensuelle** : Évolution des commandes par mois

### Partie 3 : Répartition des ventes

Les scripts dans `sql-scripts/03_sales_distribution.sql` examinent :

8. **Ventes par catégorie** : Chiffre d'affaires et pourcentage par catégorie de pizza
9. **Ventes par taille** : Performance des différentes tailles de pizza

### Partie 4 : Analyse des performances

Les scripts dans `sql-scripts/04_top_bottom_analysis.sql` identifient :

10. **Top 5 pizzas** : Les 5 pizzas générant le plus de revenus
11. **Bottom 5 pizzas** : Les 5 pizzas les moins vendues en quantité

## ⚙️ Configuration

### Prérequis

- SQL Server 2017 ou supérieur
- SQL Server Management Studio (SSMS) ou Azure Data Studio
- Power BI Desktop (optionnel, pour la visualisation)

### Installation

1. Clonez ce repository :
```bash
git clone https://github.com/malijama/pizza-sales-analysis.git
cd pizza-sales-analysis
```

2. Connectez-vous à votre instance SQL Server

3. Créez la base de données :
```sql
CREATE DATABASE Pizza_DB;
```

4. Importez vos données dans la table `pizza_sales`

## 🚀 Utilisation

### Exécution des scripts SQL

Les scripts sont organisés par thématique. Exécutez-les dans l'ordre :

1. **Analyses KPI** :
```bash
sql-scripts/01_kpi_analysis.sql
```

2. **Analyses de tendances** :
```bash
sql-scripts/02_trend_analysis.sql
```

3. **Distribution des ventes** :
```bash
sql-scripts/03_sales_distribution.sql
```

4. **Analyse Top/Bottom** :
```bash
sql-scripts/04_top_bottom_analysis.sql
```

### Connexion à Power BI

1. Ouvrez Power BI Desktop
2. Sélectionnez "Obtenir des données" > "SQL Server"
3. Configurez la connexion :
   - **Serveur** : localhost\MOHAMED54FE
   - **Base de données** : Pizza_DB
4. Sélectionnez la table `pizza_sales`
5. Créez vos visualisations basées sur les KPI

## 📈 Résultats

Les analyses permettent de répondre aux questions business suivantes :

- Quel est le chiffre d'affaires total et la valeur moyenne des commandes ?
- Combien de pizzas sont vendues en moyenne par commande ?
- Quels jours de la semaine et quels mois sont les plus actifs ?
- Quelles catégories et tailles de pizza génèrent le plus de revenus ?
- Quels produits doivent être promus ou retirés du menu ?

## 📁 Structure du projet

```
pizza-sales-analysis/
│
├── README.md
├── sql-scripts/
│   ├── 01_kpi_analysis.sql          # KPI principaux
│   ├── 02_trend_analysis.sql        # Analyses temporelles
│   ├── 03_sales_distribution.sql    # Répartition des ventes
│   └── 04_top_bottom_analysis.sql   # Top et bottom performers
│
└── images/                          # Captures d'écran et visualisations
```

## 👨‍💻 Auteur

**Mohamed**
- GitHub: [@malijama](https://github.com/malijama)

## 📝 Licence

Ce projet est libre d'utilisation à des fins éducatives et personnelles.

---

*Généré avec passion pour l'analyse de données* 🍕📊
