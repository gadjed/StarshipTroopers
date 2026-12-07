#!/usr/bin/env bash
# Запуск dev-сервера «Орда» у локальній мережі.
# Використання: ./start_me.sh [хост] [порт]   (за замовчуванням 192.168.0.6:3001)
set -euo pipefail

cd "$(dirname "$0")"
HOST="${1:-192.168.0.6}"
PORT="${2:-3001}"

if ! command -v npm >/dev/null 2>&1; then
  echo "Потрібен Node.js з npm: https://nodejs.org" >&2
  exit 1
fi

# Перевстановлюємо залежності, лише якщо їх нема або package.json новіший за node_modules.
if [ ! -d node_modules ] || [ package.json -nt node_modules ]; then
  echo "▶ Встановлюю залежності…"
  npm install
  touch node_modules
fi

echo "▶ Запускаю на http://${HOST}:${PORT}/ (Ctrl+C — зупинити)"
exec npx vite --host "$HOST" --port "$PORT" --strictPort
