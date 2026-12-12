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

echo "Initialization completed."