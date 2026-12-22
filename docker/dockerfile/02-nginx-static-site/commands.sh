#!/usr/bin/env bash
set -e
docker build -t my-site ./my-site
docker run -d -p 8081:80 --name my-site my-site
sleep 1
curl -sS http://localhost:8081/ | head -20
docker ps --filter name=my-site
docker logs my-site | tail -10
docker stop my-site && docker rm my-site
