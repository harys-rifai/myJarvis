#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${VLLM_HOST:-}" ]]; then
  if [[ -t 0 ]]; then
    read -r -p "9Router API URL [http://localhost:20128]: " VLLM_HOST
    VLLM_HOST="${VLLM_HOST:-http://localhost:20128}"
  else
    echo "Set VLLM_HOST or run this script in an interactive terminal." >&2
    exit 1
  fi
fi

if [[ -z "${VLLM_API_KEY:-}" ]]; then
  if [[ -t 0 ]]; then
    read -r -s -p "9Router API key: " VLLM_API_KEY
    printf '\n'
  else
    echo "Set VLLM_API_KEY or run this script in an interactive terminal." >&2
    exit 1
  fi
fi

if [[ -z "${VLLM_API_KEY}" ]]; then
  echo "The 9Router API key cannot be empty." >&2
  exit 1
fi

VLLM_MODEL="${VLLM_MODEL:-bigcode/starcoder2-15b}"

# OpenJarvis appends /v1 to the base URL when calling OpenAI-compatible APIs.
VLLM_HOST="${VLLM_HOST%/}"
VLLM_HOST="${VLLM_HOST%/v1}"
export VLLM_HOST VLLM_API_KEY

cd "$(dirname "$0")"

API_PORT=8000
GUI_PORT=5173

# Stop only a server and frontend owned by the OpenJarvis CLI.
uv run jarvis stop >/dev/null 2>&1 || true

exec uv run jarvis gui \
  --api-port "${API_PORT}" \
  --frontend-port "${GUI_PORT}" \
  --engine vllm \
  --model "${VLLM_MODEL}"
