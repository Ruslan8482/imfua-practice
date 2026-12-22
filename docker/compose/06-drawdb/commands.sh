#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf drawdb
git clone https://github.com/drawdb-io/drawdb.git drawdb
cd drawdb
docker compose up -d
sleep 40
docker compose ps
curl -sS -I http://localhost:5173/ | head -10 || true
docker compose logs --tail 20 || true
docker compose down -v
cd ..
rm -rf drawdb
