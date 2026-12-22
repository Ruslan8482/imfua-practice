#!/usr/bin/env bash
set -e
docker build -t cpp-hello ./cpp
docker run --rm cpp-hello
