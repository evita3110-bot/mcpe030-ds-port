# Preparar devkitPro + libnds

El port usa **devkitARM** (compilador cruzado ARM) y **libnds** (biblioteca de Nintendo DS). El paquete oficial recomendado para DS es `nds-dev`.

## Linux (Debian/Ubuntu x86_64)

1. Abre una terminal en la carpeta del proyecto.
2. Ejecuta `bash tools/setup_devkitpro_linux.sh` desde una cuenta con `sudo` y conexión a Internet.
3. Cierra y vuelve a abrir la terminal para recargar el entorno.
4. Ejecuta `bash tools/check_toolchain.sh`.
5. Ejecuta `bash tools/build_nds.sh`.

El instalador usa el gestor oficial de paquetes de devkitPro y solicita `nds-dev`, que incluye las herramientas y bibliotecas de Nintendo DS. La instalación puede pedir confirmación o contraseña administrativa.

## Windows

1. Descarga el instalador oficial desde <https://github.com/devkitPro/installer/releases>.
2. Instálalo y selecciona el componente **Nintendo DS Development** (NDS), que instala devkitARM y libnds.
3. Abre la consola MSYS2/devkitPro instalada por el propio instalador.
4. En esa consola, entra en la carpeta del proyecto y ejecuta `make`.

No ejecutes `make` desde CMD/PowerShell sin configurar las variables y rutas del entorno devkitPro.

## Salida esperada

El `Makefile` define `TARGET := mcpe030_ds`; la regla de libnds debe producir `mcpe030_ds.nds` en la raíz del proyecto. Comprueba el resultado en un emulador de Nintendo DS antes de probarlo en hardware.

## Diagnóstico

- `DEVKITPRO is not set`: abre una terminal nueva de devkitPro o define `DEVKITPRO` y `DEVKITARM`.
- `nds_rules` no encontrado: falta `libnds` / el paquete `nds-dev`.
- `arm-none-eabi-g++` no encontrado: falta devkitARM o no se ha cargado el PATH.
- Error de enlace por bibliotecas: confirma que el paquete NDS se instaló completo. Este prototipo sólo enlaza `libnds9` y `libfat`; no requiere Maxmod.

## Estado de esta copia

Los scripts de preparación y comprobación están incluidos. La instalación automática no se pudo ejecutar en el entorno de creación del archivo porque no resuelve DNS hacia los servidores externos; por tanto, aquí no se ha descargado ni instalado el toolchain y todavía no se ha producido una ROM `.nds`.

## Compilación automática en GitHub Actions

El proyecto incluye `.github/workflows/build-nds.yml`. Al subirlo a un repositorio GitHub en la rama `main` o `master`, o al ejecutar manualmente el flujo **Build Nintendo DS ROM**, GitHub Actions usa la imagen `devkitpro/devkitarm`, instala `nds-dev`, ejecuta `tools/build_nds.sh` y publica `mcpe030_ds.nds` como artefacto `mcpe030-ds-rom` si la compilación termina correctamente.
