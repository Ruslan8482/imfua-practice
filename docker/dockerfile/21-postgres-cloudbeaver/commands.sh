#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t my-postgres-cloudbeaver-init .
docker network create pg-net3 2>/dev/null || true
docker rm -f pg-db3 cloudbeaver-ui 2>/dev/null || true
docker run -d --name pg-db3 --network pg-net3 my-postgres-cloudbeaver-init
docker run -d --name cloudbeaver-ui --network pg-net3 -p 8979:8978 dbeaver/cloudbeaver:latest
sleep 20
docker ps --filter name=pg-db3 --filter name=cloudbeaver-ui
docker exec pg-db3 psql -U myuser -d mydatabase -c "SELECT * FROM checks;"
curl -sS -I http://localhost:8979/ | head -5
docker rm -f pg-db3 cloudbeaver-ui
docker network rm pg-net3 || true
docker image rm my-postgres-cloudbeaver-init || true
