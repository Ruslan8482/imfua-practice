#!/usr/bin/env bash
set -e
docker build -t my-ts-app ./TypeScript
docker run --rm my-ts-app
