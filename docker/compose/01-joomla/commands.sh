#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker compose up -d
sleep 35
docker compose ps
curl -sS -I http://localhost:8082/ | head -15
docker compose logs --tail 20 joomla
docker compose down -v
