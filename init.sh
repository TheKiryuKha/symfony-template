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

# Colors
RESET='\033[0m'
BOLD='\033[1m'
RED='\033[31m'
GREEN='\033[32m'
CYAN='\033[36m'
YELLOW='\033[33m'

if [ "$#" -ne 2 ]; then
    printf "${RED}${BOLD}Error: Invalid arguments.${RESET}\n"
    printf "Usage: %s <service_name> <docker_network>\n" "$0"
    exit 1
fi

SERVICE_NAME="$1"
DOCKER_NETWORK="$2"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export SERVICE_NAME DOCKER_NETWORK

printf "\n"
printf "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "${CYAN}${BOLD}          PROJECT INITIALIZATION${RESET}\n"
printf "${CYAN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "\n"
printf "  Service name   : ${BOLD}%s${RESET}\n" "$SERVICE_NAME"
printf "  Docker network : ${BOLD}%s${RESET}\n" "$DOCKER_NETWORK"
printf "\n"

UPDATED_FILES=0

while IFS= read -r -d '' file; do
    if grep -IqE '\{SERVICE_NAME\}|\{DOCKER_NETWORK\}' "$file"; then
        perl -pi -e '
            s/\{SERVICE_NAME\}/$ENV{SERVICE_NAME}/g;
            s/\{DOCKER_NETWORK\}/$ENV{DOCKER_NETWORK}/g;
        ' "$file"

        printf "  ${GREEN}✔${RESET} %s\n" "${file#"$ROOT_DIR"/}"

        UPDATED_FILES=$((UPDATED_FILES + 1))
    fi
done < <(
    find "$ROOT_DIR" \
        \( -type d \( \
            -name .git \
            -o -name vendor \
            -o -name node_modules \
            -o -name var \
        \) -prune \) \
        -o -type f \
        ! -path "$ROOT_DIR/$(basename "$0")" \
        ! -name composer.lock \
        ! -name symfony.lock \
        -print0
)

printf "\n"
printf "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "${GREEN}${BOLD}       ✔ INITIALIZATION COMPLETED${RESET}\n"
printf "${GREEN}${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "\n"
printf "  Updated files  : %s\n" "$UPDATED_FILES"
printf "  Service name   : %s\n" "$SERVICE_NAME"
printf "  Docker network : %s\n" "$DOCKER_NETWORK"
printf "\n"
printf "  ${YELLOW}${BOLD}NEXT STEP${RESET}\n"
printf "\n"
printf "      ${BOLD}make init${RESET}\n"
printf "\n"
printf "  You can now safely delete this script.\n"
printf "\n"
printf "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"

