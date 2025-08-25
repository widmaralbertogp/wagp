#!/bin/bash

# Uso: ./init_repo.sh proyecto-x1 "Descripción del repo"

if [ -z "$1" ]; then
  echo "❌ Debes indicar el nombre del proyecto. Ej: ./init_repo.sh proyecto-x1"
  exit 1
fi

PROYECTO=$1
DESCRIPCION=$2
BASE_DIR=~/proyectos

cd $BASE_DIR/$PROYECTO || exit

git init
git add .
git commit -m "🚀 Versión inicial de $PROYECTO"

# Crear repo en GitHub con CLI (gh debe estar instalado y logueado)
if command -v gh &> /dev/null; then
  gh repo create $PROYECTO --public --description "$DESCRIPCION" --source=. --remote=origin --push
else
  echo "⚠️ No tienes gh instalado. Crea el repo manualmente en GitHub y haz:"
  echo "git remote add origin git@github.com:TU-USUARIO/$PROYECTO.git"
  echo "git push -u origin main"
fi

echo "✅ Repositorio $PROYECTO listo en GitHub"