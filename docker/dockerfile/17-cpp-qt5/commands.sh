#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t qt5-docker-app .
set +e
timeout 5 docker run --rm -e DISPLAY=$DISPLAY -e QT_QPA_PLATFORM=xcb qt5-docker-app
RC=$?
set -e
echo "RUN_EXIT=$RC (expected nonzero in headless environment without X server)"
docker image rm qt5-docker-app || true
