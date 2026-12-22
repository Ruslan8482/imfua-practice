#!/usr/bin/env bash
set -e
docker build -t python-hello ./Python
docker run --rm python-hello
