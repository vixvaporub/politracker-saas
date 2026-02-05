# Architecture Technique

## Vue d'ensemble

PolitTracker utilise une architecture multi-tenant avec Row-Level Security (RLS) PostgreSQL.

## Stack Technique

- **Backend** : Python 3.11 + FastAPI
- **Frontend** : React 18 + Vite
- **Database** : PostgreSQL 16
- **Déploiement** : Docker Compose

## Sécurité

- JWT pour l'authentification
- RLS PostgreSQL pour l'isolation des données
- Bcrypt pour le hachage des mots de passe

## Diagrammes

Voir les fichiers dans ce dossier pour plus de détails.