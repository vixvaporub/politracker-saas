# PolitTracker SaaS - Plateforme de Suivi de Programme Politique

## 🎯 Vue d'ensemble

PolitTracker est une solution SaaS B2B/B2G multi-tenant permettant aux municipalités de suivre et communiquer sur l'avancement de leurs promesses électorales.

### Fonctionnalités clés

- ✅ **Multi-tenant** : Architecture isolée par municipalité avec RLS PostgreSQL
- 📊 **Tableaux de bord** : Visualisations interactives (graphiques, KPIs)
- 📝 **Audit Trail** : Traçabilité complète de toutes les modifications
- 📄 **Export PDF** : Génération de rapports de bilan de mandat
- 🎨 **White Label** : Personnalisation aux couleurs de chaque ville
- 🔒 **RGPD Compliant** : Gestion du consentement et droit à l'oubli
- 👥 **Gestion des rôles** : Admin, Contributeur, Citoyen (lecture seule)

## 🚀 Démarrage Rapide

### Installation

```bash
# 1. Cloner le repository
git clone https://github.com/votre-org/politracker-saas.git
cd politracker-saas

# 2. Configurer l'environnement
cp .env.example .env

# 3. Lancer avec Docker
docker-compose up -d

# 4. Accéder à l'application
# Frontend : http://localhost:3000
# API : http://localhost:8000/docs
```

### Créer une première municipalité

```bash
./scripts/provision_municipality.sh "Ville de Démo" "ville-demo" "admin@demo.fr" "password123"
```

## 📚 Documentation

Voir le dossier `docs/` pour la documentation complète.

## 📄 Licence

MIT License - Voir LICENSE pour plus de détails.
