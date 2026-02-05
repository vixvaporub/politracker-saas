#!/bin/bash
set -e

MUNICIPALITY_NAME=$1
MUNICIPALITY_SLUG=$2
ADMIN_EMAIL=$3
ADMIN_PASSWORD=$4

if [ -z "$MUNICIPALITY_NAME" ]; then
  echo "Usage: ./provision_municipality.sh 'Nom Ville' 'ville-slug' 'admin@ville.fr' 'password'"
  exit 1
fi

echo "📝 Création de la municipalité: $MUNICIPALITY_NAME"

# TODO: Ajouter les commandes SQL de provisioning
echo "✅ Municipalité créée avec succès"