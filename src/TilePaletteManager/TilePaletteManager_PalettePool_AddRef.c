/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AddRef func_0800717C
// AddRef: model the unchanged r0 as a pass-through, as in a constructor.
#include "prelude.h"
#include "gbaio.h"

typedef struct {
    u8 pad[0x4C];
    u32 f4c;
} RefCounted;

void *TilePaletteManager_PalettePool_AddRef(void *self)
{
    RefCounted *pool = *(RefCounted **)(MEM_IWRAM + 0x404);
    ++pool->f4c;
    return self;
}
