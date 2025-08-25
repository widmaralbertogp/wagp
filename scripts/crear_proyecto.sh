#!/bin/bash

# Uso: ./crear_proyecto.sh proyecto-x1

if [ -z "$1" ]; then
  echo "❌ Debes indicar el nombre del proyecto. Ej: ./crear_proyecto.sh proyecto-x1"
  exit 1
fi

PROYECTO=$1
BASE_DIR=~/proyectos

mkdir -p $BASE_DIR/$PROYECTO/{css,js,media}
touch $BASE_DIR/$PROYECTO/index.html
touch $BASE_DIR/$PROYECTO/README.md

echo "<!DOCTYPE html>
<html lang=\"en\">
<head>
  <meta charset=\"UTF-8\">
  <title>$PROYECTO</title>
  <link rel=\"stylesheet\" href=\"css/styles.css\">
</head>
<body>
  <h1>Bienvenido a $PROYECTO</h1>
  <script src=\"js/app.js\"></script>
</body>
</html>" > $BASE_DIR/$PROYECTO/index.html

echo "# $PROYECTO
Proyecto inicial en HTML, CSS y JS puro.
" > $BASE_DIR/$PROYECTO/README.md