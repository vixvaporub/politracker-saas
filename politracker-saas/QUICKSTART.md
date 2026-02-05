# 🚀 Guide de Démarrage Rapide - PolitTracker SaaS

## Installation en 5 minutes

### 1️⃣ Prérequis

- Docker Desktop installé
- Git installé
- Un terminal (Terminal, PowerShell, ou Git Bash)

### 2️⃣ Cloner et configurer

```bash
# Cloner le projet
git clone <votre-repo-url>
cd politracker-saas

# Copier le fichier d'environnement
cp .env.example .env

# Optionnel : Éditer .env pour personnaliser
# nano .env  (Linux/Mac)
# notepad .env  (Windows)
```

### 3️⃣ Lancer l'application

```bash
# Démarrer tous les services
docker-compose up -d

# Vérifier que tout fonctionne
docker-compose ps
```

Vous devriez voir :
- ✅ politracker_db (PostgreSQL)
- ✅ politracker_api (Backend FastAPI)
- ✅ politracker_frontend (React)
- ✅ politracker_adminer (Interface DB)

### 4️⃣ Accéder à l'application

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3000 | Interface utilisateur |
| **API Docs** | http://localhost:8000/docs | Documentation Swagger |
| **Adminer** | http://localhost:8080 | Interface base de données |

**Connexion Adminer :**
- Système : PostgreSQL
- Serveur : postgres
- Utilisateur : politracker_user
- Mot de passe : (celui dans .env)
- Base : politracker

### 5️⃣ Créer votre première municipalité

```bash
# Rendre le script exécutable (Linux/Mac uniquement)
chmod +x scripts/provision_municipality.sh

# Créer une municipalité
./scripts/provision_municipality.sh \
  "Ville de Paris" \
  "ville-paris" \
  "admin@paris.fr" \
  "SecurePassword123"
```

## 📊 Tester l'API

### Avec curl

```bash
# Health check
curl http://localhost:8000/health

# Lister les mesures (nécessite un token JWT)
curl http://localhost:8000/api/v1/measures
```

### Avec l'interface Swagger

Ouvrez http://localhost:8000/docs et testez directement les endpoints.

## 🛠️ Commandes utiles

```bash
# Voir les logs en temps réel
docker-compose logs -f

# Voir les logs d'un service spécifique
docker-compose logs -f backend

# Redémarrer un service
docker-compose restart backend

# Arrêter tous les services
docker-compose down

# Arrêter et supprimer les volumes (⚠️ perte de données)
docker-compose down -v

# Reconstruire les images
docker-compose build

# Accéder au shell du backend
docker-compose exec backend bash

# Exécuter une commande dans le backend
docker-compose exec backend python -m pytest
```

## 🐛 Dépannage

### Le frontend ne démarre pas

```bash
# Reconstruire l'image
docker-compose build frontend
docker-compose up -d frontend
```

### Erreur de connexion à la base de données

```bash
# Vérifier que PostgreSQL est bien démarré
docker-compose ps postgres

# Voir les logs PostgreSQL
docker-compose logs postgres

# Redémarrer la base
docker-compose restart postgres
```

### Port déjà utilisé

Si un port est déjà utilisé, éditez `docker-compose.yml` :

```yaml
# Exemple : changer le port frontend de 3000 à 3001
ports:
  - "3001:5173"  # au lieu de "3000:5173"
```

## 📖 Prochaines étapes

1. **Personnaliser** : Modifiez les couleurs, le logo dans la table `municipalities`
2. **Ajouter des mesures** : Via l'API ou l'interface
3. **Configurer les rôles** : Créez des utilisateurs avec différents niveaux d'accès
4. **Explorer** : Consultez la documentation dans `/docs`

## 🆘 Besoin d'aide ?

- Documentation complète : `docs/`
- Issues GitHub : <votre-repo>/issues
- Email : support@politracker.com

---

**Bon développement ! 🚀**
