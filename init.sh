#!/usr/bin/env bash

#                  ☾
#        ✦                     .
#
#      ╰━━━━━━━━━━━━━━━━━━━━━╯
#        ━━━━━━━━━━━━━━━━━━━
#           ┃     ┃     ┃
#       ━━━━━━━━━━━━━━━━━━━━━
#           ┃           ┃
#           ┃           ┃
#           ┃           ┃
#     ──────┸───────────┸──────
#
#       コードに魂を込めて
#       this script was vibe coded.

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <service_name> <docker_network>"
    exit 1
fi

SERVICE_NAME="$1"
DOCKER_NETWORK="$2"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export SERVICE_NAME DOCKER_NETWORK

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# Install Symfony
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

echo "Installing Symfony..."

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

docker run --rm \
    -v "$TEMP_DIR:/app" \
    composer:2 \
    create-project symfony/skeleton:"8.2.x-dev" /app \
    --no-interaction \
    --no-install \
    --no-scripts \
    --ignore-platform-reqs

cp -Rf "$TEMP_DIR"/. "$ROOT_DIR"/

echo "Symfony skeleton installed."

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# Replace template placeholders
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

echo "Configuring service: $SERVICE_NAME"
echo "Configuring network: $DOCKER_NETWORK"

find "$ROOT_DIR" \
    \( -type d \( -name .git -o -name vendor -o -name node_modules \) -prune \) \
    -o -type f ! -path "$ROOT_DIR/$(basename "$0")" -print0 |
while IFS= read -r -d '' file; do
    if grep -IqE '\{SERVICE_NAME\}|\{DOCKER_NETWORK\}' "$file"; then
        perl -pi -e '
            s/\{SERVICE_NAME\}/$ENV{SERVICE_NAME}/g;
            s/\{DOCKER_NETWORK\}/$ENV{DOCKER_NETWORK}/g;
        ' "$file"

        echo "Updated: $file"
    fi
done

echo "Initialization completed. You can delete this file. Run make init to complete installation"