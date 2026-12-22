#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
docker build -t ftxui-demo .
# TUI needs TTY; run briefly to show it starts (headless CI-like log)
timeout 5 docker run --rm ftxui-demo || true
docker image rm ftxui-demo || true
