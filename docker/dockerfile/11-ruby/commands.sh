#!/usr/bin/env bash
set -e
docker build -t ruby-hello ./Ruby
docker run --rm ruby-hello
