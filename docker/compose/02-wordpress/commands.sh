#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker compose up -d
sleep 25
docker compose ps
curl -sS -I http://localhost:8086/ | head -10
docker compose logs --tail 20 wordpress
docker compose down -v
