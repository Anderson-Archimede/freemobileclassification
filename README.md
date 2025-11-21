# Tableau de Bord d'Analyse SAV Free - Streamlit

## Description du Projet

Ce projet présente un tableau de bord interactif développé avec Streamlit pour l'analyse des conversations Twitter liées au service après-vente (SAV) de Free. L'application permet de visualiser des indicateurs clés de performance (KPI) et de générer des analyses détaillées adaptées à différents profils utilisateurs : Manager, Data Analyst et Agent SAV.

L'architecture modulaire du projet (`app_core`) facilite la maintenance et l'évolution de l'application, tandis qu'un jeu de données d'exemple permet une démonstration immédiate en environnement local ou sur Streamlit Cloud.

## Architecture du Projet

### Structure des Modules

- `app.py` : Point d'entrée principal de l'application Streamlit, gérant les filtres et l'orchestration des sections d'interface utilisateur
- `app_core/` : Modules métier organisés par responsabilité
  - `config.py` : Configuration, constantes et paramètres de l'application
  - `data.py` : Chargement, validation et préparation des données
  - `metrics.py` : Calculs métiers (temps de réponse, conversions)
  - `plots.py` : Génération des visualisations avec Plotly
  - `sections.py` : Composants d'interface utilisateur réutilisables
- `Data/` : Fichiers CSV nécessaires au fonctionnement
  - `sample_clients.csv` : Échantillon de tweets clients pour la démonstration
  - `reponses_free.csv` : Réponses du SAV Free pour le calcul des temps de réponse
- `.streamlit/config.toml` : Configuration du thème visuel conforme à la charte graphique Free
- `scripts/` : Scripts utilitaires
  - `generate_sample.py` : Génération d'échantillons à partir d'un dataset complet

## Prérequis

- Python 3.10 ou supérieur
- Gestionnaire de paquets Python (`pip`, `uv`, `pipenv`, etc.)

## Installation

### Configuration de l'environnement virtuel

```bash
python -m venv .venv
. .venv/Scripts/activate  # PowerShell
# ou
source .venv/bin/activate  # Linux/Mac
```

### Installation des dépendances

```bash
pip install -r requirements.txt
```

## Utilisation

### Lancement de l'application

```bash
streamlit run app.py
```

### Fonctionnalités principales

1. **Import de données** : Chargement d'un fichier CSV personnalisé ou utilisation de l'échantillon fourni (`Data/sample_clients.csv`)
2. **Filtrage dynamique** : Application de filtres sur les dates, thèmes, sentiments, types d'incidents et niveaux d'urgence
3. **Sélection de profil** : Adaptation de l'interface selon le profil utilisateur (Manager, Data analyst, Agent SAV)
4. **Visualisations interactives** : Graphiques générés avec Plotly permettant l'exploration des données
5. **Export de données** : Export des résultats filtrés au format CSV

Les réponses du SAV Free sont chargées depuis `Data/reponses_free.csv` pour permettre le calcul des temps de réponse moyens et médians.

## Jeux de Données

### Fichiers fournis

- `Data/sample_clients.csv` : Échantillon de tweets couvrant différents sentiments, niveaux d'urgence et types d'incidents
- `Data/reponses_free.csv` : Réponses du SAV Free utilisées pour l'analyse des délais de réponse

### Génération d'un nouvel échantillon

Si vous disposez d'un fichier CSV complet (`free_tweet_classified_clean.csv`), vous pouvez générer un nouvel échantillon :

```bash
python scripts/generate_sample.py \
  --source Data/free_tweet_classified_clean.csv \
  --dest Data/sample_clients.csv \
  --rows 400
```

Le script équilibre automatiquement les tweets SAV et non-SAV dans l'échantillon généré.

## Tests

### Exécution des tests unitaires

```bash
pytest
```

Les tests couvrent les fonctions de calcul des temps de réponse (`compute_response_time`) et de formatage temporel (`minutes_to_dhm`).

### Vérification pré-commit

Un script de vérification est disponible pour valider le code avant un commit :

```bash
python scripts/pre_commit_check.py
```

Ce script vérifie les imports, la présence des fichiers de données requis et exécute la suite de tests.

## Déploiement

### Déploiement sur Streamlit Cloud

Un guide complet de déploiement est disponible dans [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md).

#### Procédure rapide

1. Pousser le dépôt sur GitHub (les fichiers de données d'exemple sont inclus)
2. Accéder à [streamlit.io/cloud](https://streamlit.io/cloud)
3. Créer une nouvelle application :
   - Sélectionner le dépôt GitHub et la branche
   - Spécifier `app.py` comme fichier principal
   - Conserver le runtime Python par défaut (3.10+)
4. Streamlit Cloud installera automatiquement les dépendances depuis `requirements.txt`, appliquera le thème défini dans `.streamlit/config.toml` et utilisera les fichiers de données fournis

#### Mises à jour

Les modifications poussées sur la branche principale déclenchent automatiquement un redéploiement de l'application sur Streamlit Cloud.

## Documentation Technique

- **Architecture** : [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)
- **Déploiement** : [`docs/DEPLOYMENT.md`](docs/DEPLOYMENT.md)

## Contribution

Ce projet a été développé dans le cadre d'un travail académique de niveau Master. Pour toute question ou suggestion d'amélioration, veuillez consulter la documentation technique ou créer une issue sur le dépôt GitHub.

---

**Auteur** : [Votre nom]  
**Institution** : [Votre institution]  
**Date** : 2025
