# Imagem do banco do Perambulando: PostgreSQL 17 + PostGIS + esquema e dados iniciais.
# Os scripts de /docker-entrypoint-initdb.d só rodam quando o volume está vazio,
# então "docker compose down" e "up" não apagam nem repetem nada.
# Build (na raiz do repositório):
#   docker build -f docker/db/Dockerfile -t adrianodev22/perambulando-db:1.0 .
FROM postgres:17-trixie

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        postgresql-17-postgis-3 \
        postgresql-17-postgis-3-scripts \
    && rm -rf /var/lib/apt/lists/*

COPY docker/db-init/*.sql /docker-entrypoint-initdb.d/
