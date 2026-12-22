#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker compose up -d
sleep 15
docker compose ps
curl -sS -I http://localhost:8083/ | head -10
docker compose logs --tail 20 mysql
docker compose logs --tail 20 phpmyadmin
docker compose exec -T mysql mysql -uroot -proot -e "SHOW DATABASES;"
docker compose down -v
