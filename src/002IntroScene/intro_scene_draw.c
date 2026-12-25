/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"

// DrawPart: submit one layer of an intro segment. The four resource entries
// follow the header in the same stack object passed to the scene queue.
typedef struct { u32 data; u16 count; } ResourceEntry;
typedef struct { ResourceEntry entries[4]; } ResourceEntryList;
typedef struct {
    u16 x, y, palette, tile, priority;
    u32 effect;
    u8 flip, matrix;
    u32 mode;
    u8 enabled;
    ResourceEntryList resources;
} IntroDrawParams;

void func_0805E5A4(void *, u32);
u16 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
u16 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
void *SceneContext_GetResourceQueue(void *);
void func_0805E6E0(void *, u32, u16, void *);

// Pass the virtual method in r3 and the structure return buffer in r0.
typedef struct { u8 bytes[4]; } __attribute__((aligned(4))) ResourceLookup;
void _call_via_r3(void *, void **, u16, ResourceLookup);
void *CopyEntries(void *, const void *, u32) asm("memcpy");

static inline u32 ReadResourcePointer(u32 *p) { return *p; }
static inline void GetResourceEntries(ResourceEntryList *out, void **manager, u16 id, ResourceLookup *method)
{
    _call_via_r3(out, manager, id, *method);
}

void IntroScene_DrawPart(void *ctx, u32 x, u32 y, int kind) asm("func_080035E0");
void IntroScene_DrawPart(void *ctx, u32 x, u32 y, int kind)
{
    IntroDrawParams draw;
    ResourceEntryList loaded;
    ResourceEntryList *resources;
    ResourceEntry *first, *second, *third, *fourth;
    void **manager, **vt;
    i32 index;
    u8 *slot;
    void *queue;
    u32 ptr;
    i32 count;

    draw.x = 0;
    draw.y = 0;
    draw.palette = 0;
    draw.tile = 0;
    draw.priority = 0;
    draw.effect = 0;
    draw.flip = 0;
    draw.matrix = 0;
    draw.mode = 0;
    draw.enabled = 0;
    first = &draw.resources.entries[0]; draw.resources.entries[0].data = 0; first->count = 0;
    second = &draw.resources.entries[1]; draw.resources.entries[1].data = 0; second->count = 0;
    third = &draw.resources.entries[2]; draw.resources.entries[2].data = 0; third->count = 0;
    fourth = &draw.resources.entries[3]; draw.resources.entries[3].data = 0; fourth->count = 0;
    resources = (ResourceEntryList *)first;

    switch (kind) {
    case 0:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91A);
        slot = (u8 *)ctx + 0x6CD0;
        draw.tile = TilePaletteManager_TilePool_ResolveHandle(slot, *(u32 *)(slot + 4));
        break;
    case 1:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91B);
        slot = (u8 *)ctx + 0x6CD8;
        draw.tile = TilePaletteManager_TilePool_ResolveHandle(slot, *(u32 *)(slot + 4));
        break;
    case 2:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91C);
        slot = (u8 *)ctx + 0x6CE0;
        draw.tile = TilePaletteManager_TilePool_ResolveHandle(slot, *(u32 *)(slot + 4));
        break;
    }

    slot = (u8 *)ctx + 0x6B80;
    manager = *(void ***)slot;
    vt = *(void ***)manager;
    index = *(u16 *)(slot + 0xC);
    GetResourceEntries(&loaded, manager, *(u16 *)(*(u8 **)((u8 *)ctx + 0x6B84) + (index << 2)),
                       (ResourceLookup *)(vt + 4));
    // The original calls memcpy even though source and destination coincide.
    CopyEntries(&loaded, &loaded, sizeof(loaded));
    *resources = loaded;
    draw.x = x;
    draw.y = y;
    draw.priority = 0;
    slot = (u8 *)ctx + 0x6CE8;
    draw.palette = TilePaletteManager_PalettePool_HandleToIndex(slot, *(u32 *)(slot + 4));
    draw.enabled = 1;
    queue = SceneContext_GetResourceQueue(ctx);
    ptr = ReadResourcePointer(&draw.resources.entries[0].data);
    count = 0;
    if (ptr)
        count = resources->entries[0].count;
    func_0805E6E0(queue, ptr, count, &draw);
}
