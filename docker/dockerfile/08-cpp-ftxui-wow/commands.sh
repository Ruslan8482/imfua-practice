#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t ftxui-wow .
timeout 5 docker run --rm ftxui-wow || true
docker image rm ftxui-wow || true
