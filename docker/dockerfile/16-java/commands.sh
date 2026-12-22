#!/usr/bin/env bash
set -e
docker build -t my-java-app ./java
docker run --rm my-java-app
