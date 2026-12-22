#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t myapp-dotnet .
docker rm -f myapp-dotnet 2>/dev/null || true
docker run -d -p 8081:80 --name myapp-dotnet myapp-dotnet
sleep 3
curl -sS http://localhost:8081/
docker rm -f myapp-dotnet
docker image rm myapp-dotnet || true
