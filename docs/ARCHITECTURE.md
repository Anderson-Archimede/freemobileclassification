# Architecture Streamlit SAV Free

## Vision

Offrir un tableau de bord Streamlit prêt pour Streamlit Cloud reposant sur une architecture modulaire, testable et évolutive. Les responsabilités sont séparées de façon à pouvoir enrichir facilement les analyses, sécuriser le chargement des données utilisateurs et déployer l’application de manière fiable.

## Modules

| Module | Rôle | Détails clés |
| ------ | ---- | ------------ |
| `app_core.config` | Paramètres, thèmes, chemins | Palette Free, mapping sentiments/urgences, résolution cross-platform du dossier `Data`, références vers les CSV (réponses + échantillon). |
| `app_core.data` | Chargement et validation des datasets | Fonctions `load_clients(uploaded_file)` & `load_replies(path)` décorées avec `st.cache_data`, contrôle des colonnes critiques, normalisation des dates, génération des colonnes dérivées (`date`, `week`, etc.). |
| `app_core.metrics` | Calculs métiers | `compute_response_time` (moyenne/médiane) et utilitaires `minutes_to_dhm`, plus helpers futurs (taux incidents, SLA, etc.). |
| `app_core.plots` | Génération des figures Plotly | Fonctions pures (`sentiment_pie`, `urgency_bar`, `incident_top`, `volume_line`, `heatmap_activity`) appliquant automatiquement le thème Free. |
| `app_core.sections` | Composants UI Streamlit | Regroupe l’affichage des KPIs, graphiques et tableaux, chaque section recevant les `DataFrame` déjà filtrés. |

## Flow

1. **Entrée utilisateur** – chargement CSV via `st.sidebar.file_uploader` ou bouton “Utiliser l’échantillon” pointant vers `Data/sample_clients.csv`.
2. **Data layer** – `app_core.data.load_clients` valide/normalise le fichier, tandis que `load_replies` récupère `reponses_free.csv`.
3. **Filtrage** – les filtres de la barre latérale renvoient un `df_filtered` et `df_sav`.
4. **Metrics + plots** – fonctions pures reçoivent les DataFrame filtrés et retournent KPIs/figures.
5. **Sections UI** – orchestrées dans `app.py`, elles affichent KPI, graphiques, heatmap, et tableaux d’exemples de délais.

## Qualité et déploiement

- **Tests** : `pytest` pour `minutes_to_dhm` et `compute_response_time` (cas nominaux, défaillances, colonnes manquantes).
- **Config Streamlit** : `.streamlit/config.toml` fixe la palette et le layout.
- **Packaging** : `requirements.txt` contient versions figées (`streamlit`, `pandas`, `plotly`, `pytest`).
- **Documentation** : `README.md` décrit l’utilisation locale, l’import du CSV et le workflow de déploiement Streamlit Cloud.

Cette architecture garantit une séparation claire des préoccupations, simplifie l’écriture de tests, et facilite l’ajout de nouvelles vues (par exemple, onglets “Opérations” ou “Tendances”) sans alourdir `app.py`.


