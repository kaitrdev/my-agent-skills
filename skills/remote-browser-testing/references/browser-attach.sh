#!/usr/bin/env bash
set -euo pipefail

BROWSER="${1:-msedge}"
SESSION="${2:-qa-${BROWSER}-$(date +%s)-$$}"

case "$BROWSER" in
  msedge)
    HOST="192.168.3.20:8101"
    ;;
  chrome)
    HOST="192.168.3.20:8102"
    ;;
  webkit)
    HOST="192.168.3.20:8103"
    ;;
  firefox)
    HOST="192.168.3.20:8104"
    ;;
  *)
    echo "Unsupported browser: $BROWSER" >&2
    exit 1
    ;;
esac

ENDPOINT="ws://${HOST}/cli"

exec playwright-cli -s="$SESSION" attach \
  --endpoint="$ENDPOINT"
