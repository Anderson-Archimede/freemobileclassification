# Guide de Déploiement sur Streamlit Cloud

## Prérequis

Avant de procéder au déploiement, les éléments suivants doivent être en place :

1. **Compte GitHub** : Le code source doit être hébergé sur un dépôt GitHub
2. **Compte Streamlit Cloud** : Créer un compte gratuit sur https://streamlit.io/cloud
3. **Fichiers requis** : Le dépôt doit contenir les fichiers suivants :
   - `app.py` : Point d'entrée principal de l'application
   - `requirements.txt` : Liste des dépendances Python
   - `.streamlit/config.toml` : Configuration du thème visuel
   - `Data/sample_clients.csv` : Données d'exemple pour la démonstration
   - `Data/reponses_free.csv` : Réponses SAV pour le calcul des temps de réponse

## Procédure de Déploiement

### Étape 1 : Préparation du Dépôt GitHub

Si le dépôt n'est pas encore initialisé :

```bash
# Initialiser le dépôt Git
git init

# Ajouter tous les fichiers au suivi de version
git add .

# Créer le commit initial
git commit -m "Initial commit: Dashboard Free SAV Streamlit"

# Créer le dépôt sur GitHub (via l'interface web ou GitHub CLI)
# Puis ajouter le remote
git remote add origin https://github.com/VOTRE_USERNAME/VOTRE_REPO.git

# Renommer la branche principale et pousser le code
git branch -M main
git push -u origin main
```

### Étape 2 : Configuration sur Streamlit Cloud

1. Accéder à https://share.streamlit.io/ et se connecter avec un compte GitHub
2. Cliquer sur le bouton "New app"
3. Remplir le formulaire de configuration :
   - **Repository** : Sélectionner le dépôt GitHub contenant le code
   - **Branch** : Spécifier la branche à déployer (généralement `main`)
   - **Main file path** : Indiquer le chemin du fichier principal (`app.py`)
   - **App URL** : Choisir un identifiant unique pour l'URL de l'application (exemple : `free-sav-dashboard`)
4. Cliquer sur le bouton "Deploy" pour lancer le déploiement

### Étape 3 : Vérification Post-Déploiement

Streamlit Cloud effectue automatiquement les opérations suivantes :

- Installation des dépendances Python depuis `requirements.txt`
- Application de la configuration du thème depuis `.streamlit/config.toml`
- Démarrage de l'application

**Vérifications à effectuer** :

- L'application se charge correctement avec les données d'exemple
- Les filtres de la barre latérale fonctionnent
- Les visualisations s'affichent sans erreur
- La fonctionnalité d'export CSV est opérationnelle
- Les différents profils utilisateurs (Manager, Data analyst, Agent SAV) sont accessibles

### Étape 4 : Mises à Jour

Pour mettre à jour l'application après des modifications :

```bash
# Effectuer les modifications dans le code
git add .
git commit -m "Description des modifications apportées"
git push origin main
```

Streamlit Cloud détecte automatiquement les changements sur la branche principale et redéploie l'application.

## Structure du Projet Requise

La structure suivante doit être respectée pour un déploiement réussi :

```
streamlit/
├── app.py                    # Point d'entrée principal
├── requirements.txt          # Dépendances Python
├── .streamlit/
│   └── config.toml          # Configuration thème
├── app_core/                # Modules métier
│   ├── __init__.py
│   ├── config.py
│   ├── data.py
│   ├── metrics.py
│   ├── plots.py
│   └── sections.py
├── Data/
│   ├── sample_clients.csv    # Données d'exemple (requis)
│   └── reponses_free.csv     # Réponses SAV (requis)
├── tests/
│   └── test_metrics.py       # Tests unitaires
└── README.md                 # Documentation
```

## Configuration Avancée

### Variables d'Environnement et Secrets

Si l'application nécessite des clés API ou d'autres informations sensibles :

1. Dans l'interface Streamlit Cloud, accéder à **Settings** → **Secrets**
2. Ajouter les secrets au format TOML :

```toml
[secrets]
api_key = "votre_cle_secrete"
database_url = "votre_url_de_base_de_donnees"
```

3. Utiliser les secrets dans le code :

```python
import streamlit as st

api_key = st.secrets["api_key"]
database_url = st.secrets["database_url"]
```

## Résolution de Problèmes

### L'application ne démarre pas

- Vérifier que `app.py` est présent à la racine du dépôt
- Vérifier que `requirements.txt` contient toutes les dépendances nécessaires
- Consulter les logs de déploiement dans l'interface Streamlit Cloud pour identifier les erreurs

### Erreurs liées aux données

- Vérifier l'existence des fichiers `Data/sample_clients.csv` et `Data/reponses_free.csv`
- Vérifier que les colonnes requises sont présentes dans les fichiers CSV
- Vérifier les permissions de lecture des fichiers

### Problèmes de performance

- Limiter la taille des fichiers CSV d'exemple pour réduire les temps de chargement
- Utiliser le décorateur `@st.cache_data` pour mettre en cache les données lourdes (déjà implémenté dans le code)

## Documentation Complémentaire

- Documentation officielle Streamlit Cloud : https://docs.streamlit.io/streamlit-community-cloud
- Support GitHub : Créer une issue dans le dépôt du projet pour signaler un problème

---

**Note** : Ce guide a été rédigé dans le cadre d'un projet académique. Pour toute question technique, consulter la documentation officielle de Streamlit Cloud.
