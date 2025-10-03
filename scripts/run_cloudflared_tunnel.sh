#!/usr/bin/env bash
set -euo pipefail

# Quick cloudflared helper for development
# By default this script starts a temporary tunnel that forwards to localhost:3001
# If you provide --name <tunnel-name> the script will attempt to run that named tunnel
# Usage:
#   ./scripts/run_cloudflared_tunnel.sh [--name <tunnel-name>] [--port <local-port>] [extra cloudflared args]

PORT=3001
TUNNEL_NAME=""
EXTRA_ARGS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --name)
      TUNNEL_NAME="$2"; shift 2;;
    --port)
      PORT="$2"; shift 2;;
    --)
      shift; break;;
    *)
      EXTRA_ARGS+=("$1"); shift;;
  esac
done

if ! command -v cloudflared >/dev/null 2>&1; then
  echo "cloudflared not found in PATH. Install it from Cloudflare: https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation"
  exit 2
fi

if [[ -n "${TUNNEL_NAME}" ]]; then
  echo "Attempting named tunnel '${TUNNEL_NAME}' -> http://localhost:${PORT}"
  if cloudflared tunnel list 2>/dev/null | grep -q "${TUNNEL_NAME}"; then
    exec cloudflared tunnel run "${TUNNEL_NAME}" "${EXTRA_ARGS[@]}"
  else
    echo "Named tunnel '${TUNNEL_NAME}' not found. Falling back to a temporary quick tunnel."
  fi
fi

echo "Starting a temporary quick tunnel to http://localhost:${PORT}"
exec cloudflared tunnel --url "http://localhost:${PORT}" "${EXTRA_ARGS[@]}"
