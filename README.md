# Revishop API: Node.js + MongoDB con Docker

API REST (Express + Mongoose) del marketplace de segunda mano Revishop.
Imágenes publicadas en GitHub Container Registry:

- `ghcr.io/TU_USUARIO/revishop-api:1.0`: la API
- `ghcr.io/TU_USUARIO/revishop-mongo:1.0`: MongoDB 7.0 con los datos iniciales

## Requisitos

Solo Docker (con Docker Compose). No hace falta instalar Node.js ni MongoDB.

## Puesta en marcha

```bash
git clone https://github.com/TU_USUARIO/revishop-docker.git
cd revishop-docker
cp .env.example .env      # y edita .env: contraseña y JWT_SECRET
docker compose pull       # descarga las imágenes desde ghcr.io
docker compose up -d      # arranca MongoDB y la API
```

Abre http://localhost:3000/api/shop/products · Documentación: http://localhost:3000/api/docs

## Parar

```bash
docker compose down       # para y borra los contenedores (los datos se conservan)
docker compose down -v    # además BORRA los datos (vuelven los iniciales)
```
