#ifndef CN_TABLES_H
#define CN_TABLES_H
#include "prelude.h"

struct IdleAnimationEntry { u8 weight, padding; u16 animation_id; };
struct CoordinatePair { u16 x, y; };

// Addresses are 32-bit GBA ROM addresses, not host pointers.
struct MapPiece {
    u8 width, height;
    u16 reserved;
    u32 blocks[3];
    u32 masks[2];
};
struct MapInfo {
    u32 tiles, palette, palette2;
    u32 layers[3];
    u32 terrain, terrain_map;
    u16 width, height;
    u8 indoor, reserved[3];
};

EXTERN_C
extern const struct MapPiece gPieceTable[82];
extern const struct MapInfo gMapTable[66];
extern const struct IdleAnimationEntry gIdleAnimations[4];
extern const struct CoordinatePair gCoordinateTable[4];
EXTERN_C_END
#endif
