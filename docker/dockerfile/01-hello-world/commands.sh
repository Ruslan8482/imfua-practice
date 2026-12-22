#!/usr/bin/env bash
set -e
docker build -t hello-world ./hello-world
docker run --rm hello-world
