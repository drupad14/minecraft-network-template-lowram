#!/bin/bash
ROOT="$(cd "$(dirname "$0")" && pwd)"
if [ ! -f "$ROOT/survival/start.sh" ]; then
  bash "$ROOT/setup.sh" || exit 1
fi
if [ ! -f "$ROOT/survival/paper.jar" ]; then
  echo "Download Paper from the link in plugins.md and save it as survival/paper.jar."
  exit 1
fi
cd "$ROOT/survival" || exit 1
exec bash start.sh
