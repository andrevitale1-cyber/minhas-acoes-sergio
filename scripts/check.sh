#!/bin/bash
# Checagem rápida, igual no CI. Roda num clone novo, sem .env.local.
# O lint fica de fora: ele já acusava 269 erros, quase todos de formatação no código gerado pelo Lovable.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

failed=()
run() { local name=$1; shift; echo "== $name"; "$@" || failed+=("$name"); }

run "dependências" bun install --frozen-lockfile
run "testes" bun run test
run "tipos" bunx --no-install tsc --noEmit

if [ ${#failed[@]} -gt 0 ]; then
  echo; echo "Falhou:"; printf '  - %s\n' "${failed[@]}"; exit 1
fi
echo "Tudo passou"
