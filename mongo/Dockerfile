FROM mongo:7.0
LABEL org.opencontainers.image.source=https://github.com/yonderus/revishop-docker


# Los datos y el script, en la carpeta que MongoDB ejecuta al inicializarse
COPY data/ /docker-entrypoint-initdb.d/data/
COPY 01-importar-datos.sh /docker-entrypoint-initdb.d/

# Windows: quitar los finales de línea CRLF y hacerlo ejecutable (en Windows no existe chmod)
RUN sed -i 's/\r$//' /docker-entrypoint-initdb.d/01-importar-datos.sh \
 && chmod +x /docker-entrypoint-initdb.d/01-importar-datos.sh
