#!/bin/sh
set -eu

RAW_URL="https://raw.githubusercontent.com/chumachenko-vy/gitleaks-pre-commit/main"

log() { echo "[install] $*"; }

command -v git  >/dev/null 2>&1 || { log "git не знайдено"; exit 1; }
command -v curl >/dev/null 2>&1 || { log "curl не знайдено"; exit 1; }

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  log "Це не git-репозиторій. Запусти команду всередині свого репо."
  exit 1
fi

hooks_dir=$(git rev-parse --git-path hooks)
mkdir -p "$hooks_dir"
hook="$hooks_dir/pre-commit"

if [ -f "$hook" ] && ! grep -q "gitleaks" "$hook"; then
  cp "$hook" "$hook.bak"
  log "Наявний pre-commit hook збережено як $hook.bak"
fi

curl -fsSL "$RAW_URL/pre-commit" -o "$hook"
chmod +x "$hook"
git config gitleaks.enable true

log "✅ Hook встановлено у $hook"
log "gitleaks встановиться автоматично під час першого коміту."
log "Вимкнути: git config gitleaks.enable false"
