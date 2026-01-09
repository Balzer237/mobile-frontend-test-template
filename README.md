# Flutter Admin Dashboard - Sales & Analytics

Une reproduction fidèle et moderne de la maquette de tableau de bord d'administration. Ce projet met l'accent sur la modularité, la testabilité et une interface utilisateur (UI) soignée utilisant des graphiques avancés.

## Fonctionnalités

* **KPI Overview** : Cartes récapitulatives avec icônes et variations de couleurs.
* **Sales Line Chart** : Graphique linéaire complexe avec dégradés (gradients) et légendes personnalisées.
* **Monthly Bar Chart** : Graphique à barres interactif pour le suivi mensuel.
* **Custom Orders Table** : Tableau détaillé avec composants `CustomProfil` pour les clients et produits.
* **Navigation Double** :
    * **Sidebar (Gauche)** : Menu principal avec sections dépliables (accordéons).
    * **Right Drawer** : Panneau de profil utilisateur et réglages rapides.
* **Responsive Header** : Barre de recherche, fil d'Ariane et gestionnaire de notifications.

## Bibliothèques utilisées (Dependencies)

Le projet s'appuie sur les packages suivants pour garantir performance et esthétique :

| Librairie | Version | Usage |
| :--- | :--- | :--- |
| `fl_chart` | ^0.66.0 | Moteur de rendu des graphiques (Lignes et Barres). |
| `google_fonts` | ^6.1.0 | Typographie moderne et lisible. |
| `flutter_test` | SDK | Framework de tests unitaires et de widgets. |

## 🏗 Architecture du Code

Le projet suit une approche modulaire pour faciliter la maintenance :

```text
lib/
├── models/           # Modèles de données (Order, SalesData, NavItem)      
├── pages/            # Écrans principaux (DashboardScreen)
├── widgets/          # Widgets complexes (SalesLineChart, SidebarNavigation)
└── mock/             # Données de test (mock_sales_data.dart)