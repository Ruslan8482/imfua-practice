#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t my-postgres-adminer-init .
docker network create pg-net 2>/dev/null || true
docker rm -f pg-db adminer-ui 2>/dev/null || true
docker run -d --name pg-db --network pg-net -e POSTGRES_USER=myuser -e POSTGRES_PASSWORD=mypassword -e POSTGRES_DB=mydatabase my-postgres-adminer-init
docker run -d --name adminer-ui --network pg-net -p 8088:8080 adminer:latest
sleep 10
docker ps --filter name=pg-db --filter name=adminer-ui
docker exec pg-db psql -U myuser -d mydatabase -c "SELECT * FROM notes;"
curl -sS -I http://localhost:8088/ | head -5
docker rm -f pg-db adminer-ui
docker network rm pg-net || true
docker image rm my-postgres-adminer-init || true
