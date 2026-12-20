#!/usr/bin/env bash
# Builds the server folders from the flat files in this repo.
# Safe to re-run: it never overwrites files that already exist.
set -e
cd "$(dirname "$0")"

mkdir -p proxy
[ -f proxy/velocity.toml ] || cp velocity.toml proxy/velocity.toml
[ -f proxy/start.sh ] || cp start-proxy.sh proxy/start.sh

# Random forwarding secret shared by the proxy and every backend.
if [ ! -f proxy/forwarding.secret ]; then
  head -c 32 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 24 > proxy/forwarding.secret
fi
SECRET=$(cat proxy/forwarding.secret)

make_backend() {  # name maximum heap
  mkdir -p "$1/config"
  [ -f "$1/server.properties" ] || cp "$1-server.properties" "$1/server.properties"
  if [ ! -f "$1/start.sh" ]; then
    sed "s/^XMX=.*/XMX=$2/" start-backend.sh > "$1/start.sh"
  fi
  if [ ! -f "$1/config/paper-global.yml" ]; then
    sed "s/CHANGE_ME_PASTE_FORWARDING_SECRET_HERE/$SECRET/" paper-global.example.yml > "$1/config/paper-global.yml"
  fi
}

make_backend survival 1G

chmod +x proxy/start.sh survival/start.sh 2>/dev/null || true

echo "Done. Folders created: proxy survival"
echo "Next: add velocity.jar to proxy/ and paper.jar to survival/, then see README.md."
echo "Keep proxy/forwarding.secret private. It is git-ignored."
