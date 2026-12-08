# Sistemas ampliados del port MCPE 0.3.0

## Implementado en esta iteración
- Atlas original `assets/terrain.png` convertido a RGB5A1 de Nintendo DS y embebido en `source/terrain_tex.h`.
- Render de bloques con UV por cara y selección de tiles por ID de bloque (mapeo inicial aproximado, requiere validación visual en emulador/hardware).
- Generación de vetas de carbón/hierro, grava/terreno de costa, pequeños charcos y árboles.
- Entidades ampliadas a cerdo, vaca, oveja, gallina, zombi, esqueleto, creeper, araña y humanoide provisional; modelos cuboidales articulados y movimiento oscilante.
- IA de persecución/huida/errancia y enfriamiento de contacto.
- Recetas rápidas ampliadas: tronco→tablones, tablones→mesa, carbón+combustible→antorchas, adoquín→horno, tablones→cofre, arena→cristal y piedra→ladrillos.

## No afirmar como terminado
- Las coordenadas de tiles deben contrastarse con el atlas ejecutando el juego; algunos tiles pueden necesitar corrección.
- Las texturas de mobs originales están conservadas, pero estos modelos aún no muestrean sus PNG; las formas son aproximaciones geométricas, no rigs originales.
- La tabla de recetas no es el catálogo completo certificado de MCPE 0.3.0.
- No hay pathfinding de navegación, combate completo, drops/loot completos, animaciones esqueléticas, estructuras originales ni generación infinita.
- No se ha compilado aquí: requiere devkitPro/libnds.

The demangled APK symbols identify recipe registration groups such as `StructureRecipes`, `ToolRecipes`, `WeaponRecipes` and `ClothDyeRecipes`, but symbol names do not contain the actual recipe registrations or their method bodies. Those exact definitions have not been reconstructed in this build.
