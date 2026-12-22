#!/usr/bin/env bash
set -e
docker build -t my-node-app ./Node_js
docker run -d -p 3000:3000 --name my-node-app my-node-app
sleep 2
curl -sS http://localhost:3000/
docker logs --tail 10 my-node-app
docker stop my-node-app && docker rm my-node-app
