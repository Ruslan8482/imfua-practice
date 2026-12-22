#!/usr/bin/env bash
set -e
docker build -t my-flask-app ./Flask_Python_Mini
docker run -d --name my-running-app -p 8082:5000 my-flask-app
sleep 3
curl -sS http://localhost:8082/
echo
curl -sS http://localhost:8082/health
echo
docker logs --tail 20 my-running-app
docker stop my-running-app && docker rm my-running-app
