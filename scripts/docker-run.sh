#!/usr/bin/env bash
set -euo pipefail
echo "Starting docker-compose..."
docker-compose up --build -d
echo "Services:"
docker-compose ps
