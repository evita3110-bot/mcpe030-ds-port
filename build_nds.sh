#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$ROOT"
"$SCRIPT_DIR/check_toolchain.sh"
make clean
make -j"$(getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)"
if [[ -f mcpe030_ds.nds ]]; then
  echo "ROM generada: $ROOT/mcpe030_ds.nds"
else
  echo "La compilación terminó, pero no aparece mcpe030_ds.nds; revisa la salida de make."
  exit 1
fi
