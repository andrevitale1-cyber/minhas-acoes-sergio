#!/bin/bash
# Checagem rápida, igual no CI. Roda num clone novo, sem .env.local.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

failed=()
run() { local name=$1; shift; echo "== $name"; "$@" || failed+=("$name"); }

run "dependências" bun install --frozen-lockfile
run "testes" bun run test
run "tipos" bunx --no-install tsc --noEmit
run "lint" bun run lint

if [ ${#failed[@]} -gt 0 ]; then
  echo; echo "Falhou:"; printf '  - %s\n' "${failed[@]}"; exit 1
fi
echo "Tudo passou"
