#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SERVER_DIR="$ROOT/infrastructure/vanilla"
VERSION="26.4"

echo "== SAMAY setup =="
if ! command -v java >/dev/null 2>&1; then
  echo "Java не найдена. Установи Java 25 (JDK), затем повтори запуск."
  exit 1
fi

JAVA_MAJOR="$(java -version 2>&1 | awk -F '[".]' '/version/ {print $2; exit}')"
if [[ "${JAVA_MAJOR:-0}" -lt 25 ]]; then
  echo "Нужна Java 25 или новее. Сейчас обнаружена Java ${JAVA_MAJOR:-unknown}."
  exit 1
fi

if ! command -v curl >/dev/null 2>&1 || ! command -v jq >/dev/null 2>&1; then
  echo "Нужны curl и jq. Установи jq, например: brew install jq"
  exit 1
fi

mkdir -p "$SERVER_DIR"
MANIFEST="$(mktemp)"
VERSION_JSON="$(mktemp)"
trap 'rm -f "$MANIFEST" "$VERSION_JSON"' EXIT

echo "Получаю официальный манифест Mojang..."
curl -fsSL https://piston-meta.mojang.com/mc/game/version_manifest_v2.json -o "$MANIFEST"

VERSION_URL="$(jq -r --arg v "$VERSION" '.versions[] | select(.id == $v) | .url' "$MANIFEST" | head -n 1)"
if [[ -z "$VERSION_URL" || "$VERSION_URL" == "null" ]]; then
  echo "Версия $VERSION не найдена в официальном манифесте Mojang."
  exit 1
fi

curl -fsSL "$VERSION_URL" -o "$VERSION_JSON"
SERVER_URL="$(jq -r '.downloads.server.url // empty' "$VERSION_JSON")"
if [[ -z "$SERVER_URL" ]]; then
  echo "В манифесте версии отсутствует ссылка на server.jar."
  exit 1
fi

echo "Скачиваю Minecraft Java $VERSION server.jar..."
curl -fL "$SERVER_URL" -o "$SERVER_DIR/server.jar"

if [[ ! -f "$SERVER_DIR/eula.txt" ]]; then
  printf 'eula=false\n' > "$SERVER_DIR/eula.txt"
fi

if [[ ! -f "$SERVER_DIR/server.properties" ]]; then
  cat > "$SERVER_DIR/server.properties" <<'PROPS'
motd=SAMAY | Vanilla Test
server-port=25565
online-mode=true
max-players=10
view-distance=8
simulation-distance=6
difficulty=normal
gamemode=survival
force-gamemode=false
spawn-protection=16
enable-command-block=false
PROPS
fi

echo
echo "Готово. Серверный файл скачан в:"
echo "$SERVER_DIR/server.jar"
echo
echo "Прочитай EULA и вручную установи eula=true в:"
echo "$SERVER_DIR/eula.txt"
echo "Затем запусти ./scripts/run-vanilla.sh"
