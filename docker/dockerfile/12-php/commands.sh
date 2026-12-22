#!/usr/bin/env bash
set -e
docker build -t php-hello ./php
docker run --rm php-hello
