# MCPE 0.3.0 — Nintendo DS port prototype

This package is now a playable-systems prototype, not a finished Minecraft port. It includes a small voxel sandbox implementation for Nintendo DS using libnds/libfat. It does **not** yet reproduce the original Pocket Edition engine or its exact algorithms.

## Implemented in source (current prototype)
- First-person-style movement, turning, jump, gravity and voxel collision.
- 32×32 terrain divided conceptually into 8×8 regions, with trees, ore veins, gravel pockets, coast water and small ponds.
- Original terrain atlas converted to Nintendo DS RGB5A1 and sampled for block faces (tile coordinates are an initial mapping that needs visual validation).
- Block targeting, breaking, collecting and placing; nine-slot hotbar and save/load.
- Data-driven quick crafting subset: log→4 planks, planks→crafting table/sticks/chest, coal+stick→torches, cobblestone→furnace.
- Nine entity categories, cuboid body parts, basic leg motion, wandering, passive fleeing, hostile pursuit and contact cooldown.

This is still a porting prototype, not a feature-complete recreation of MCPE 0.3.0.

## Build
Install devkitPro with Nintendo DS development tools (`devkitARM`, `libnds`, `libfat`). See `docs/devkitpro_setup.md`. On Linux, run `bash tools/setup_devkitpro_linux.sh`, then `bash tools/check_toolchain.sh` and `bash tools/build_nds.sh`. On Windows, use the official devkitPro installer and its MSYS2/devkitPro terminal. The expected output is `mcpe030_ds.nds`; test it in an emulator before hardware. A FAT-capable flashcart is required for save support.

## Controls
D-pad move; L/R turn; A jump; X craft; Y or START save; B change hotbar slot. Touch left half to break the targeted block; right half to place the selected block.

## Known limitations
- The APK's native ARM library is not directly executable on Nintendo DS; its original game logic has not yet been faithfully ported.
- The renderer now samples an RGB5A1 conversion of the extracted terrain atlas for block faces; tile coordinates are an initial mapping and require visual validation on DS.
- Terrain is a bounded test world, not infinite Minecraft terrain.
- Mob shapes are expanded cuboid approximations with basic movement/AI; original mob PNGs are preserved but not yet mapped onto model UVs. Recipes are an expanded starter subset, not the verified complete 0.3.0 list. Full pathfinding, combat, durability, water physics, lighting, caves, original structures, multiplayer and exact behavior remain incomplete.
- This source has not been compiled with devkitPro in this environment, so hardware compatibility still needs a local build/test pass.

See `docs/systems_upgrade.md` for the precise scope of this upgrade.
