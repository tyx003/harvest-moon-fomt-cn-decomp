/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
extern u8 D_080E6B38[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Releases pooled records and owned dialog resources before destroying the base UI object. */
#define FIELD_AT(base, type, offset) (*(type)((i8 *)(base) + (offset)))

void TilePaletteManager_PalettePool_Release(void *, i32);                  /* extern */
void TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* extern */
void TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* extern */
void TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* extern */
void SceneContext_Destroy(void *, i32);              /* extern */
void func_08050A98(i32, i32);                     /* extern */

static inline void DestroyRange(void *first) { void *p; void *base; if(first != NULL) { p=first+16; if(first != p) { base=first; do { p-=8; TilePaletteManager_PalettePool_ReleaseHandle(p, FIELD_AT(p,i32 *,4)); TilePaletteManager_PalettePool_Release(p,2); } while(base!=p); } } }
void func_080E098C(void *self, i32 flags) {
    i32 dialog;
    void *unusedStart;
    void *slotArrayStart;
    void *slotRecord;
    void *record4B8;
    void *record4B0;
    void *record4A8;
    void *record4A0;
    void *record498;
    void *record490;
    void *record488;
    void *record480;
    void *record478;
    void *record470;
    void *record468;
    void *record4F8;
    void *record4F0;
    void *record4E8;
    void *record4E0;
    void *record4D8;
    void *record4D0;
    void *record4C8;
    void *record4C0;
    void *lastSlot;
    void *unusedCursor;
    void *slotCursor;

    FIELD_AT(self, i32 *, 0x23A0) = (i32)(D_080E6B38);
    lastSlot = self + 0x540;
    DestroyRange(self+0x548);
    TilePaletteManager_TilePool_ReleaseHandle(lastSlot, FIELD_AT(lastSlot, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(lastSlot, 2);
    slotArrayStart = self + 0x500;
    if (slotArrayStart != NULL) {
        slotCursor = self + 0x540;
        if (slotArrayStart != slotCursor) {
            do {
                slotCursor -= 0x10;
                slotRecord = slotCursor + 8;
                TilePaletteManager_PalettePool_ReleaseHandle(slotRecord, FIELD_AT(slotRecord, i32 *, 4));
                TilePaletteManager_PalettePool_Release(slotRecord, 2);
                TilePaletteManager_TilePool_ReleaseHandle(slotCursor, FIELD_AT(slotCursor, i32 *, 4));
                TilePaletteManager_Unresolved_080079F0(slotCursor, 2);
            } while ((self + 0x500) != slotCursor);
        }
    }
    record4F8 = self + 0x4F8;
    TilePaletteManager_PalettePool_ReleaseHandle(record4F8, FIELD_AT(record4F8, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4F8, 2);
    record4F0 = self + 0x4F0;
    TilePaletteManager_TilePool_ReleaseHandle(record4F0, FIELD_AT(record4F0, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4F0, 2);
    record4E8 = self + 0x4E8;
    TilePaletteManager_PalettePool_ReleaseHandle(record4E8, FIELD_AT(record4E8, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4E8, 2);
    record4E0 = self + 0x4E0;
    TilePaletteManager_TilePool_ReleaseHandle(record4E0, FIELD_AT(record4E0, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4E0, 2);
    record4D8 = self + 0x4D8;
    TilePaletteManager_PalettePool_ReleaseHandle(record4D8, FIELD_AT(record4D8, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4D8, 2);
    record4D0 = self + 0x4D0;
    TilePaletteManager_TilePool_ReleaseHandle(record4D0, FIELD_AT(record4D0, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4D0, 2);
    record4C8 = self + 0x4C8;
    TilePaletteManager_TilePool_ReleaseHandle(record4C8, FIELD_AT(record4C8, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4C8, 2);
    record4C0 = self + 0x4C0;
    TilePaletteManager_PalettePool_ReleaseHandle(record4C0, FIELD_AT(record4C0, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4C0, 2);
    record4B8 = self + 0x4B8;
    TilePaletteManager_TilePool_ReleaseHandle(record4B8, FIELD_AT(record4B8, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4B8, 2);
    record4B0 = self + 0x4B0;
    TilePaletteManager_PalettePool_ReleaseHandle(record4B0, FIELD_AT(record4B0, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4B0, 2);
    record4A8 = self + 0x4A8;
    TilePaletteManager_TilePool_ReleaseHandle(record4A8, FIELD_AT(record4A8, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record4A8, 2);
    record4A0 = self + 0x4A0;
    TilePaletteManager_PalettePool_ReleaseHandle(record4A0, FIELD_AT(record4A0, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record4A0, 2);
    record498 = self + 0x498;
    TilePaletteManager_TilePool_ReleaseHandle(record498, FIELD_AT(record498, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record498, 2);
    record490 = self + 0x490;
    TilePaletteManager_PalettePool_ReleaseHandle(record490, FIELD_AT(record490, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record490, 2);
    record488 = self + 0x488;
    TilePaletteManager_TilePool_ReleaseHandle(record488, FIELD_AT(record488, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record488, 2);
    record480 = self + 0x480;
    TilePaletteManager_PalettePool_ReleaseHandle(record480, FIELD_AT(record480, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record480, 2);
    record478 = self + 0x478;
    TilePaletteManager_TilePool_ReleaseHandle(record478, FIELD_AT(record478, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record478, 2);
    record470 = self + 0x470;
    TilePaletteManager_PalettePool_ReleaseHandle(record470, FIELD_AT(record470, i32 *, 4));
    TilePaletteManager_PalettePool_Release(record470, 2);
    record468 = self + 0x468;
    TilePaletteManager_TilePool_ReleaseHandle(record468, FIELD_AT(record468, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(record468, 2);
    FIELD_AT(self, i32 *, 0x1D0) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x1A0) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x170) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x140) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x110) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0xE0) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0xB0) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x80) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x50) = (i32)(D_080E4E68);
    FIELD_AT(self, i32 *, 0x20) = (i32)(D_080E4E68);
    dialog = FIELD_AT(self, i32 *, 0x10);
    if (dialog != 0) {
        func_08050A98(dialog, 3);
    }
    SceneContext_Destroy(self, flags);
}
