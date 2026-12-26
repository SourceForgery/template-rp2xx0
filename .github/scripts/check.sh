#!/usr/bin/env bash
set -euo pipefail
printf '[%s] Checking %s\n' "$(date -u +%FT%T.%3NZ)" "$1"
make check TARGET="$1"
