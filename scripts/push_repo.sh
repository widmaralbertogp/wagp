#!/bin/bash

# Uso: ./push_repo.sh proyecto-x1 "mensaje de commit"

if [ -z "$1" ]; then
  echo "❌ Debes indicar el nombre del proyecto. Ej: ./push_repo.sh proyecto-x1 \"mensaje\""
  exit 1
fi

PROYECTO=$1
MENSAJE=${2:-"Actualización"}

BASE_DIR=~/proyectos

cd $BASE_DIR/$PROYECTO || exit

git add .
git commit -m "$MENSAJE"
git push origin main

echo "✅ Cambios subidos a GitHub en $PROYECTO"
