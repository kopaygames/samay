#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SERVER_DIR="$ROOT/infrastructure/vanilla"

if [[ ! -f "$SERVER_DIR/server.jar" ]]; then
  echo "Сначала выполни ./scripts/setup-macos.sh"
  exit 1
fi

if ! grep -q '^eula=true$' "$SERVER_DIR/eula.txt" 2>/dev/null; then
  echo "EULA не принята. Прочитай условия Minecraft EULA и только при согласии измени eula=false на eula=true."
  exit 1
fi

cd "$SERVER_DIR"
exec java -Xms2G -Xmx4G -jar server.jar --nogui
