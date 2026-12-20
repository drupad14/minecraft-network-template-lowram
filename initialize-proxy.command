#!/bin/bash
ROOT="$(cd "$(dirname "$0")" && pwd)"
if [ ! -f "$ROOT/proxy/start.sh" ]; then
  bash "$ROOT/setup.sh" || exit 1
fi
if [ ! -f "$ROOT/proxy/velocity.jar" ]; then
  echo "Download Velocity from the link in plugins.md and save it as proxy/velocity.jar."
  exit 1
fi
cd "$ROOT/proxy" || exit 1
exec bash start.sh
