# Porting status

The APK contains native ARMv7 libraries (`libminecraftpe.so` and `libminecraftpe_22.so`). These cannot be linked into an ARM9 Nintendo DS executable: the CPU ISA, ABI, memory budget, graphics API and operating environment differ. The DS port therefore needs a native reimplementation.

This revision establishes a working direction in portable C++ over libnds: bounded voxel data, player physics, block interaction, inventory, a starter crafting rule, simple entity updates, FAT serialization and fixed-function 3D rendering. The source does not claim that these systems are recovered original method bodies.

Next engineering milestones: (1) compile and test on devkitARM; (2) optimize visible-face meshing and chunk cache; (3) map the original terrain/item/mob atlases to DS textures; (4) implement original recipes and entity behavior from further static analysis; (5) improve save format with versioning and checksums; (6) profile RAM and frame time on hardware.
