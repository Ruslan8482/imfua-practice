#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker compose up -d
sleep 25
docker compose ps
curl -sS -I http://localhost:3000/ | head -10
docker compose logs --tail 20 libredb-studio
docker compose down -v
