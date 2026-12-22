#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t my-postgres-pgadmin-init .
docker network create pg-net2 2>/dev/null || true
docker rm -f pg-db2 pgadmin-ui 2>/dev/null || true
docker run -d --name pg-db2 --network pg-net2 my-postgres-pgadmin-init
docker run -d --name pgadmin-ui --network pg-net2 -p 5051:80 \
  -e PGADMIN_DEFAULT_EMAIL=admin@example.com -e PGADMIN_DEFAULT_PASSWORD=admin dpage/pgadmin4:latest
sleep 15
docker ps --filter name=pg-db2 --filter name=pgadmin-ui
docker exec pg-db2 psql -U myuser -d mydatabase -c "SELECT * FROM items;"
curl -sS -I http://localhost:5051/login | head -5
docker rm -f pg-db2 pgadmin-ui
docker network rm pg-net2 || true
docker image rm my-postgres-pgadmin-init || true
