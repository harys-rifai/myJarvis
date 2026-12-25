#!/usr/bin/env bash
set -euo pipefail
export DATABASE_URL="postgresql://postgres:Password09!@localhost:5006/db_jarvis"
export NIM_HOST="http://localhost:20128"
export NIM_API_KEY="sk-323b1494451d082d-0ovg49-7108eb06"
cd "$(dirname "$0")"

API_PORT=8000

# Release the API port from a previous dev server so `jarvis gui` can start clean.
if command -v netstat >/dev/null 2>&1; then
  OLD_PID=$(netstat -ano | awk '$4 ~ /:8000$/ && /LISTENING/ {print $5}' | tail -1)
  if [ -n "${OLD_PID:-}" ]; then
    echo "Stopping previous process on :${API_PORT} (pid ${OLD_PID})"
    taskkill /PID "${OLD_PID}" /F >/dev/null 2>&1 || true
    sleep 2
  fi
fi

exec uv run jarvis gui --api-port "${API_PORT}"