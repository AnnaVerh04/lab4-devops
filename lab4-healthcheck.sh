#!/usr/bin/env bash
set -euo pipefail

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8000/ 2>/dev/null || echo "000")

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "OK: Service is healthy (HTTP $HTTP_CODE)"
    exit 0
else
    echo "ERROR: Service returned HTTP $HTTP_CODE"
    exit 1
fi
