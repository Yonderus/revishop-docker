#!/bin/bash
# Se ejecuta SOLO la primera vez que arranca el contenedor (volumen vacío).
# Importa cada data/<coleccion>.json en la colección del mismo nombre de "secondhand-db".
set -e

for f in /docker-entrypoint-initdb.d/data/*.json; do
  coleccion=$(basename "$f" .json)
  # Las colecciones vacías se exportan como [] y no hay nada que importar
  if [ "$(tr -d '[:space:]' < "$f")" = "[]" ]; then
    echo "Saltando $coleccion (vacía)"
    continue
  fi
  echo "Importando $coleccion"
  mongoimport \
    --username "$MONGO_INITDB_ROOT_USERNAME" \
    --password "$MONGO_INITDB_ROOT_PASSWORD" \
    --authenticationDatabase admin \
    --db secondhand-db --collection "$coleccion" \
    --jsonArray --file "$f"
done
