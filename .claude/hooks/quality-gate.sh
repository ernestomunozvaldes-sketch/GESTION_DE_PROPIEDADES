#!/usr/bin/env bash
# Quality gate: se dispara antes de un `git commit` (hook PreToolUse sobre Bash).
# Bloquea el commit si lint, typecheck o tests fallan. Es tolerante mientras el
# repo aún no tiene app: si no hay package.json o el script no existe, no molesta.
set -uo pipefail

input="$(cat)"

# Extrae el comando que se va a ejecutar (con jq si está; si no, fallback a grep).
if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty' 2>/dev/null)"
else
  cmd="$(printf '%s' "$input" | grep -o '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1)"
fi

# Solo actuamos sobre `git commit`.
case "$cmd" in
  *"git commit"*) ;;
  *) exit 0 ;;
esac

ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
cd "$ROOT" || exit 0

# Sin app todavía: nada que validar.
[ -f package.json ] || exit 0

has_script() {
  node -e "process.exit(require('./package.json').scripts && require('./package.json').scripts['$1'] ? 0 : 1)" 2>/dev/null
}

fail=0
run() {
  if has_script "$1"; then
    echo "▶ quality-gate: npm run $1"
    if ! npm run "$1" --silent; then
      echo "  ✗ '$1' falló." >&2
      fail=1
    fi
  fi
}

run lint
run typecheck
run test

if [ "$fail" -ne 0 ]; then
  echo "❌ quality-gate: hay checks en rojo. Commit bloqueado — corrige y reintenta." >&2
  exit 2   # exit 2 en PreToolUse bloquea la herramienta y devuelve el motivo.
fi

echo "✅ quality-gate: lint/typecheck/tests OK."
exit 0
