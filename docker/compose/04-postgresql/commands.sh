#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker compose up -d
sleep 10
docker compose ps
docker compose logs postgres | tail -30
docker exec my-postgres psql -U myuser -d mydatabase -c "SELECT * FROM users;"
docker compose down -v
rm -rf data
