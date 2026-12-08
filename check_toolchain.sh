#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${DEVKITPRO:-}" ]]; then
  if [[ -d /opt/devkitpro ]]; then
    export DEVKITPRO=/opt/devkitpro
  else
    echo "ERROR: DEVKITPRO no está definido y no existe /opt/devkitpro."
    exit 1
  fi
fi
if [[ -z "${DEVKITARM:-}" ]]; then export DEVKITARM="$DEVKITPRO/devkitARM"; fi

missing=0
for tool in arm-none-eabi-g++ arm-none-eabi-gcc make; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf 'OK  %-20s %s\n' "$tool" "$(command -v "$tool")"
  else
    printf 'FALTA %-20s\n' "$tool"
    missing=1
  fi
done
for path in "$DEVKITPRO/libnds/include/nds.h" "$DEVKITPRO/libnds/include/nds_rules"; do
  if [[ -f "$path" ]]; then echo "OK  $path"; else echo "FALTA $path"; missing=1; fi
done
if [[ "$missing" -ne 0 ]]; then
  echo "Toolchain incompleto. Instala el paquete nds-dev con devkitPro pacman."
  exit 1
fi
echo "Entorno Nintendo DS detectado correctamente."
