#pragma once
#include <stdint.h>
static const int WORLD_X=32, WORLD_Z=32, WORLD_Y=24, CHUNK=8, HOTBAR=9, MAX_MOBS=18;
enum Block : uint8_t { AIR=0, GRASS=1, DIRT=2, STONE=3, WOOD=4, LEAVES=5, SAND=6, WATER=7, PLANK=8, COBBLE=9, BEDROCK=10, COAL_ORE=11, IRON_ORE=12, GLASS=13, CRAFTING_TABLE=14, FURNACE=15, TORCH=16, BRICK=17, GRAVEL=18, LOG=19, CHEST=20, LADDER=21, SNOW=22, CACTUS=23, STICK=24 };
enum MobType : uint8_t { MOB_PIG=0, MOB_COW=1, MOB_SHEEP=2, MOB_CHICKEN=3, MOB_ZOMBIE=4, MOB_SKELETON=5, MOB_CREEPER=6, MOB_SPIDER=7, MOB_HUMAN=8 };
struct ItemStack { uint8_t id, count; };
struct PlayerState { float x,y,z,vx,vy,vz,yaw,pitch; int8_t health; bool grounded; };
struct Mob { float x,y,z,vx,vz; uint8_t type,health; bool alive; float phase; uint8_t ai, cooldown; };
struct WorldData { uint32_t magic,seed; uint8_t blocks[WORLD_X][WORLD_Y][WORLD_Z]; };
