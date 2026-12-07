#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:5000/health}"
RETRIES="${2:-5}"

for i in $(seq 1 "$RETRIES"); do
  if curl -fsS "$URL" > /dev/null; then
    echo "Healthy: $URL"
    exit 0
  fi
  echo "Attempt $i/$RETRIES failed, retrying in 2s..."
  sleep 2
done

echo "Unhealthy: $URL" >&2
exit 1
