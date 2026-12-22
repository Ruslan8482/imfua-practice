#!/usr/bin/env bash
set -e
docker build -t rust-hello ./Rust
docker run --rm rust-hello
