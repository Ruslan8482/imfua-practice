#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t fltk-demo .
# Headless WSL: no X11 display; attempt run to capture expected GUI limitation
set +e
timeout 5 docker run --rm -e DISPLAY=$DISPLAY fltk-demo
RC=$?
set -e
echo "RUN_EXIT=$RC (expected nonzero in headless environment without X server)"
docker image rm fltk-demo || true
