@echo off
echo Initialisation du depot Git...
git init
if errorlevel 1 (
    echo Erreur lors de l'initialisation Git
    pause
    exit /b 1
)

echo Ajout des fichiers...
git add .
if errorlevel 1 (
    echo Erreur lors de l'ajout des fichiers
    pause
    exit /b 1
)

echo Creation du commit initial...
git commit -m "Initial commit: Dashboard Free SAV Streamlit - Projet Master"
if errorlevel 1 (
    echo Erreur lors du commit
    pause
    exit /b 1
)

echo Configuration de la branche main...
git branch -M main
if errorlevel 1 (
    echo Erreur lors de la configuration de la branche
    pause
    exit /b 1
)

echo Ajout du remote GitHub...
git remote add origin https://github.com/Anderson-Archimede/freemobileclassification.git
if errorlevel 1 (
    echo Le remote existe deja ou erreur lors de l'ajout
)

echo Push vers GitHub...
git push -u origin main
if errorlevel 1 (
    echo Erreur lors du push. Verifiez vos credentials GitHub.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Depot cree et pousse avec succes!
echo ========================================
pause


