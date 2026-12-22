#!/usr/bin/env bash
set -e
docker build -t pascal-app ./Pascal
docker run --rm pascal-app
