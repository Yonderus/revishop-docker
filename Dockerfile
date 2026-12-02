# 1. Imagen base: Linux Alpine con Node.js 26 ya instalado
FROM node:26-alpine
LABEL org.opencontainers.image.source=https://github.com/yonderus/revishop-docker


# 2. Carpeta de trabajo dentro de la imagen
WORKDIR /app

# 3. Primero solo los archivos de dependencias, e instalarlas
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# 4. Después, el resto del código
COPY . .

# 5. La API crea logs/access.log al arrancar: el usuario node necesita poder escribir ahí
RUN mkdir -p logs && chown node:node logs

# 6. Ejecutar con un usuario sin privilegios (no root)
USER node

# 7. Documentar el puerto en el que escucha la API
EXPOSE 3000

# 8. Comando que se ejecuta al arrancar el contenedor
CMD ["node", "src/server.js"]
