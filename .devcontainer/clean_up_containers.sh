#!/bin/bash

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)

# Change directory to the parent of the script's directory
cd "$SCRIPT_DIR/.."

echo "Changed directory to: $PWD"

# Stop ALL containers and clean up
docker compose -f .devcontainer/docker-compose.yaml down -v --remove-orphans
docker compose down -v --remove-orphans
docker network prune -f
docker volume prune -f
