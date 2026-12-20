#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

if [ ! -f proxy/forwarding.secret ] || [ ! -f survival/start.sh ]; then
  echo "Preparing server folders..."
  bash setup.sh
fi

require_file() {
  if [ ! -f "$1" ]; then
    echo "Missing $1. Follow README.md and plugins.md first." >&2
    exit 1
  fi
}

require_file proxy/velocity.jar
require_file proxy/forwarding.secret
require_file proxy/plugins/EaglerXServer.jar
require_file proxy/plugins/ViaVersion.jar
require_file proxy/plugins/ViaBackwards.jar
require_file proxy/plugins/ViaRewind.jar
require_file survival/paper.jar
require_file survival/config/paper-global.yml
require_file survival/plugins/AuthMe.jar
require_file survival/plugins/AuthMe/config.yml
require_file survival/eula.txt

if ! grep -Fxq 'eula=true' survival/eula.txt; then
  echo "Set eula=true in survival/eula.txt only if you agree to the Minecraft EULA." >&2
  exit 1
fi

if ! grep -Eq '^[[:space:]]*bungeecord:[[:space:]]*true([[:space:]]*(#.*)?)?$' survival/plugins/AuthMe/config.yml; then
  echo "Set Hooks.bungeecord: true in survival/plugins/AuthMe/config.yml before starting." >&2
  exit 1
fi

PAPER_PID=""
PROXY_PID=""

cleanup() {
  if [ -n "$PROXY_PID" ] && kill -0 "$PROXY_PID" 2>/dev/null; then
    kill -TERM "$PROXY_PID" 2>/dev/null || true
  fi
  if [ -n "$PAPER_PID" ] && kill -0 "$PAPER_PID" 2>/dev/null; then
    kill -TERM "$PAPER_PID" 2>/dev/null || true
  fi
  [ -z "$PROXY_PID" ] || wait "$PROXY_PID" 2>/dev/null || true
  [ -z "$PAPER_PID" ] || wait "$PAPER_PID" 2>/dev/null || true
}
trap cleanup EXIT
trap 'exit 130' INT TERM

echo "Starting Paper survival..."
(
  cd "$ROOT/survival"
  exec bash start.sh
) &
PAPER_PID=$!

READY=false
for ((i = 0; i < 120; i++)); do
  if ! kill -0 "$PAPER_PID" 2>/dev/null; then
    echo "Paper stopped before opening port 25568. Check survival/logs/latest.log." >&2
    exit 1
  fi
  if { echo >/dev/tcp/127.0.0.1/25568; } 2>/dev/null; then
    READY=true
    break
  fi
  sleep 1
done

if [ "$READY" != true ]; then
  echo "Paper did not become ready within 120 seconds. Check survival/logs/latest.log." >&2
  exit 1
fi

echo "Starting Velocity..."
(
  cd "$ROOT/proxy"
  exec bash start.sh
) &
PROXY_PID=$!

echo "Both servers are running. Press Ctrl+C to stop them."
wait -n "$PAPER_PID" "$PROXY_PID"
