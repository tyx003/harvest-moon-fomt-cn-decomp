#include "prelude.h"

// DrawPart: submit one layer of an intro segment. The four resource entries
// follow the header in the same stack object passed to the scene queue.
typedef struct { u32 ptr; u16 count; } Entry;
typedef struct { Entry entries[4]; } EntryList;
typedef struct {
    u16 x, y, palette, tile, unk08;
    u32 unk0C;
    u8 unk10, unk11;
    u32 unk14;
    u8 enabled;
    EntryList list;
} SpriteDesc;

void func_0805E5A4(void *, u32);
u16 func_08007D54(void *, u32);
u16 func_080074C8(void *, u32);
void *func_08008928(void *);
void func_0805E6E0(void *, u32, u16, void *);

// Pass the virtual method in r3 and the structure return buffer in r0.
typedef struct { u8 bytes[4]; } __attribute__((aligned(4))) CallTarget;
void _call_via_r3(void *, void **, u16, CallTarget);
void *CopyEntries(void *, const void *, u32) asm("memcpy");

static inline u32 ReadEntry(u32 *p) { return *p; }
static inline void GetEntries(EntryList *out, void **manager, u16 id, CallTarget *method)
{
    _call_via_r3(out, manager, id, *method);
}

void func_080035E0(void *ctx, u32 x, u32 y, int kind)
{
    SpriteDesc desc;
    EntryList tmp;
    EntryList *entries;
    Entry *e0, *e1, *e2, *e3;
    void **manager, **vt;
    i32 index;
    u8 *slot;
    void *queue;
    u32 ptr;
    i32 count;

    desc.x = 0;
    desc.y = 0;
    desc.palette = 0;
    desc.tile = 0;
    desc.unk08 = 0;
    desc.unk0C = 0;
    desc.unk10 = 0;
    desc.unk11 = 0;
    desc.unk14 = 0;
    desc.enabled = 0;
    e0 = &desc.list.entries[0]; desc.list.entries[0].ptr = 0; e0->count = 0;
    e1 = &desc.list.entries[1]; desc.list.entries[1].ptr = 0; e1->count = 0;
    e2 = &desc.list.entries[2]; desc.list.entries[2].ptr = 0; e2->count = 0;
    e3 = &desc.list.entries[3]; desc.list.entries[3].ptr = 0; e3->count = 0;
    entries = (EntryList *)e0;

    switch (kind) {
    case 0:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91A);
        slot = (u8 *)ctx + 0x6CD0;
        desc.tile = func_08007D54(slot, *(u32 *)(slot + 4));
        break;
    case 1:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91B);
        slot = (u8 *)ctx + 0x6CD8;
        desc.tile = func_08007D54(slot, *(u32 *)(slot + 4));
        break;
    case 2:
        func_0805E5A4((u8 *)ctx + 0x6B80, 0x91C);
        slot = (u8 *)ctx + 0x6CE0;
        desc.tile = func_08007D54(slot, *(u32 *)(slot + 4));
        break;
    }

    slot = (u8 *)ctx + 0x6B80;
    manager = *(void ***)slot;
    vt = *(void ***)manager;
    index = *(u16 *)(slot + 0xC);
    GetEntries(&tmp, manager, *(u16 *)(*(u8 **)((u8 *)ctx + 0x6B84) + (index << 2)),
               (CallTarget *)(vt + 4));
    // The original calls memcpy even though source and destination coincide.
    CopyEntries(&tmp, &tmp, sizeof(tmp));
    *entries = tmp;
    desc.x = x;
    desc.y = y;
    desc.unk08 = 0;
    slot = (u8 *)ctx + 0x6CE8;
    desc.palette = func_080074C8(slot, *(u32 *)(slot + 4));
    desc.enabled = 1;
    queue = func_08008928(ctx);
    ptr = ReadEntry(&desc.list.entries[0].ptr);
    count = 0;
    if (ptr)
        count = entries->entries[0].count;
    func_0805E6E0(queue, ptr, count, &desc);
}
