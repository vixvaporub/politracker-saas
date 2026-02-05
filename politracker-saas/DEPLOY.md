# 📦 Guide de Déploiement sur GitHub

## Étape 1 : Préparer votre Repository GitHub

### 1.1 Créer un nouveau repository

1. Allez sur https://github.com/new
2. Nom du repo : `politracker-saas`
3. Description : "Plateforme SaaS multi-tenant de suivi de programmes politiques municipaux"
4. Visibilité : Public ou Private selon votre besoin
5. **NE PAS** initialiser avec README, .gitignore ou LICENSE (nous les avons déjà)
6. Cliquez sur "Create repository"

## Étape 2 : Extraire et Pousser le Code

### 2.1 Extraire le ZIP

```bash
# Dézipper le fichier
unzip politracker-saas.zip

# Aller dans le dossier
cd politracker-saas
```

### 2.2 Initialiser Git

```bash
# Initialiser le repository local
git init

# Ajouter tous les fichiers
git add .

# Premier commit
git commit -m "🎉 Initial commit - PolitTracker SaaS v1.0"
```

### 2.3 Pousser sur GitHub

```bash
# Remplacer <VOTRE-USERNAME> par votre nom d'utilisateur GitHub
git remote add origin https://github.com/<VOTRE-USERNAME>/politracker-saas.git

# Pousser le code
git branch -M main
git push -u origin main
```

## Étape 3 : Configurer les Secrets GitHub

Pour les GitHub Actions (CI/CD), configurez ces secrets dans :
**Settings → Secrets and variables → Actions → New repository secret**

| Secret Name | Description | Exemple |
|-------------|-------------|---------|
| `DOCKER_USERNAME` | Votre username Docker Hub | `monuser` |
| `DOCKER_PASSWORD` | Votre password Docker Hub | `********` |
| `DATABASE_URL` | URL de production PostgreSQL | `postgresql://user:pass@host/db` |
| `SECRET_KEY` | Clé secrète JWT (générer une clé forte) | Générer avec `openssl rand -hex 32` |

## Étape 4 : Ajouter un README Badges (Optionnel)

Ajoutez ces badges en haut du README.md :

```markdown
# PolitTracker SaaS

![License](https://img.shields.io/github/license/VOTRE-USERNAME/politracker-saas)
![Python](https://img.shields.io/badge/Python-3.11-blue)
![FastAPI](https://img.shields.io/badge/FastAPI-0.109-green)
![React](https://img.shields.io/badge/React-18-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue)
```

## Étape 5 : Déploiement en Production

### Option A : Déploiement sur Heroku (Simple)

```bash
# Installer Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

# Login
heroku login

# Créer l'app
heroku create politracker-api

# Ajouter PostgreSQL
heroku addons:create heroku-postgresql:essential-0

# Déployer
git push heroku main

# Ouvrir l'app
heroku open
```

### Option B : Déploiement sur Railway.app (Recommandé)

1. Allez sur https://railway.app
2. "New Project" → "Deploy from GitHub repo"
3. Sélectionnez `politracker-saas`
4. Railway détecte automatiquement Docker Compose
5. Ajoutez les variables d'environnement dans le dashboard
6. Déployez !

### Option C : Déploiement sur VPS (Production Complète)

```bash
# Sur votre serveur (Ubuntu 22.04+)
ssh user@votre-serveur.com

# Installer Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Cloner le repo
git clone https://github.com/VOTRE-USERNAME/politracker-saas.git
cd politracker-saas

# Configurer .env
cp .env.example .env
nano .env  # Éditer avec les vrais credentials

# Démarrer
docker-compose up -d

# Configurer Nginx reverse proxy
sudo nano /etc/nginx/sites-available/politracker
```

**Configuration Nginx :**

```nginx
server {
    listen 80;
    server_name politracker.votre-domaine.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    location /api {
        proxy_pass http://localhost:8000;
        proxy_set_header Host $host;
    }
}
```

```bash
# Activer le site
sudo ln -s /etc/nginx/sites-available/politracker /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# Certificat SSL avec Let's Encrypt
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d politracker.votre-domaine.com
```

## Étape 6 : CI/CD avec GitHub Actions

Créez `.github/workflows/ci.yml` :

```yaml
name: CI/CD Pipeline

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      
      - name: Install dependencies
        run: |
          cd backend
          pip install -r requirements.txt
      
      - name: Run tests
        run: |
          cd backend
          pytest

  build:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Build and push Docker images
        run: |
          echo ${{ secrets.DOCKER_PASSWORD }} | docker login -u ${{ secrets.DOCKER_USERNAME }} --password-stdin
          docker-compose build
          docker-compose push
```

## Étape 7 : Monitoring et Maintenance

### Logs en production

```bash
# Voir les logs
docker-compose logs -f

# Logs d'un service spécifique
docker-compose logs -f backend

# Sauvegarder les logs
docker-compose logs > logs_$(date +%Y%m%d).txt
```

### Sauvegardes de base de données

```bash
# Backup manuel
docker-compose exec postgres pg_dump -U politracker_user politracker > backup_$(date +%Y%m%d).sql

# Restaurer un backup
docker-compose exec -T postgres psql -U politracker_user politracker < backup_20260206.sql
```

### Mettre à jour l'application

```bash
# Sur le serveur de production
cd politracker-saas
git pull origin main
docker-compose down
docker-compose up -d --build
```

## 🎉 Félicitations !

Votre plateforme PolitTracker SaaS est maintenant déployée !

### Checklist finale

- ✅ Code poussé sur GitHub
- ✅ Variables d'environnement configurées
- ✅ Base de données créée
- ✅ Application accessible en ligne
- ✅ SSL configuré (HTTPS)
- ✅ Sauvegardes automatiques configurées
- ✅ Monitoring en place

---

**Support** : Ouvrez une issue sur GitHub si vous rencontrez des problèmes.
