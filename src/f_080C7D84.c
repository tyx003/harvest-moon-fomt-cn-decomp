/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

/* Complete destructor of the screen object (flags bit0 = also func_080CFAE4 it).
 * The owned-member helpers come in two flavours: 073F4/07198 for one
 * member kind, 07C3C/079FC for the other; both destroy the payload
 * (member word +4) then release the 8-byte slot with flags 2. */
M2C_UNK func_08000540(i32, u16);                     /* stop the sound with the given id */
M2C_UNK func_08000608(void *);                       /* operator delete */
M2C_UNK TilePaletteManager_PalettePool_Release(void *, i32);                  /* release slot, kind A */
M2C_UNK TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);                  /* destroy payload, kind A */
M2C_UNK TilePaletteManager_Unresolved_080079F0(void *, i32);                  /* release slot, kind B */
M2C_UNK TilePaletteManager_TilePool_ReleaseHandle(void *, i32);                  /* destroy payload, kind B */
M2C_UNK SceneContext_Destroy(void *, M2C_UNK);              /* base-class destructor */
M2C_UNK func_08050A98(void *, i32);                  /* destroy window handle holder */
M2C_UNK func_08075A48(i32, i32);                     /* destroy helper of the owned sub-object */
M2C_UNK func_080CFAE4(void *);                             /* heap func_080CFAE4 */
M2C_UNK func_080E4C10(void *, i32);                  /* destroy interrupt-guard node */

void func_080C7D84(void *obj, M2C_UNK flags) {
    void *kindABeginLoop;
    void *owned; void *rows;
    void *listBase; void *listBegin;
    i32 rowsEnd;
    i32 rowsWalk;
    void *kindABegin;
    void *kindBBegin;
    void *subObj;
    void *listEnd;
    void *slot39C;
    void *slot394;
    void *slot38C;
    void *slot384;
    void *slot37C;
    void *slot374;
    void *slot36C;
    void *slot364;
    void *slot35C;
    void *slot354;
    void *listWalk;
    void *kindAWalk;
    void *kindBWalk;

    M2C_FIELD(obj, i32 *, 4) = 0x080E79A0;          /* install the destructor vtable */
    kindAWalk = obj + 0x434;
    func_08000540(0, M2C_FIELD(obj, u16 *, 0x434));  /* stop the BGM registered at +0x434 */
    M2C_FIELD(obj, i32 *, 0x534) = 0x080E4E68;      /* mark embedded vtables destroyed */
    M2C_FIELD(obj, i32 *, 0x504) = 0x080E4E68;
    M2C_FIELD(obj, i32 *, 0x4D4) = 0x080E4E68;
    func_080E4C10(obj + 0x438, 2);                   /* dismantle the interrupt-guard node */
    /* Kind-A vector: elements [obj+0x3EC, obj+0x434), destroyed backwards. */
    kindABegin = obj + 0x3EC;
    if ((kindABegin != NULL) && (kindABegin != kindAWalk)) {
        kindABeginLoop=obj+0x3EC;
        do {
            kindAWalk -= 8;
            TilePaletteManager_PalettePool_ReleaseHandle(kindAWalk, M2C_FIELD(kindAWalk, i32 *, 4));
            TilePaletteManager_PalettePool_Release(kindAWalk, 2);
        } while (kindABeginLoop != kindAWalk);
    }
    kindBBegin = obj + 0x3A4;
    listBase=obj+0x20; listBegin=obj+0x24;
    /* Kind-B vector: elements [obj+0x3A4, obj+0x3EC), destroyed backwards. */
    if (kindBBegin != NULL) {
        kindBWalk = obj + 0x3EC;
        if (kindBBegin != kindBWalk) {
            do {
                kindBWalk -= 8;
                TilePaletteManager_TilePool_ReleaseHandle(kindBWalk, M2C_FIELD(kindBWalk, i32 *, 4));
                TilePaletteManager_Unresolved_080079F0(kindBWalk, 2);
            } while ((obj + 0x3A4) != kindBWalk);
        }
    }
    /* Ten 8-byte owned members at +0x354..+0x39C. */
    slot39C = obj + 0x39C;
    TilePaletteManager_PalettePool_ReleaseHandle(slot39C, M2C_FIELD(slot39C, i32 *, 4));
    TilePaletteManager_PalettePool_Release(slot39C, 2);
    slot394 = obj + 0x394;
    TilePaletteManager_TilePool_ReleaseHandle(slot394, M2C_FIELD(slot394, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot394, 2);
    slot38C = obj + 0x38C;
    TilePaletteManager_TilePool_ReleaseHandle(slot38C, M2C_FIELD(slot38C, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot38C, 2);
    slot384 = obj + 0x384;
    TilePaletteManager_PalettePool_ReleaseHandle(slot384, M2C_FIELD(slot384, i32 *, 4));
    TilePaletteManager_PalettePool_Release(slot384, 2);
    slot37C = obj + 0x37C;
    TilePaletteManager_TilePool_ReleaseHandle(slot37C, M2C_FIELD(slot37C, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot37C, 2);
    slot374 = obj + 0x374;
    TilePaletteManager_TilePool_ReleaseHandle(slot374, M2C_FIELD(slot374, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot374, 2);
    slot36C = obj + 0x36C;
    TilePaletteManager_PalettePool_ReleaseHandle(slot36C, M2C_FIELD(slot36C, i32 *, 4));
    TilePaletteManager_PalettePool_Release(slot36C, 2);
    slot364 = obj + 0x364;
    TilePaletteManager_TilePool_ReleaseHandle(slot364, M2C_FIELD(slot364, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot364, 2);
    slot35C = obj + 0x35C;
    TilePaletteManager_PalettePool_ReleaseHandle(slot35C, M2C_FIELD(slot35C, i32 *, 4));
    TilePaletteManager_PalettePool_Release(slot35C, 2);
    slot354 = obj + 0x354;
    TilePaletteManager_TilePool_ReleaseHandle(slot354, M2C_FIELD(slot354, i32 *, 4));
    TilePaletteManager_Unresolved_080079F0(slot354, 2);
    func_08050A98(obj + 0x348, 2);                   /* destroy the window handle */
    /* 16-byte-element list: count at +0x20, elements from +0x24; the
     * element type has a trivial destructor, so the walk does nothing. */
    listEnd = listBase + ((M2C_FIELD(obj, i32 *, 0x20) * 0x10) + 4);
    listWalk = listBegin;
    if (listWalk != listEnd) {
        do {
            listWalk += 0x10;
        } while (listWalk != listEnd);
    }
    /* Owned sub-object at +0x1C: destroy its member at +0x28, walk its
     * 0x40-byte-row list {begin +0x18, end +0x1C}, func_080CFAE4 the rows, delete. */
    subObj = M2C_FIELD(obj, void **, 0x1C);
    if (subObj != NULL) {
        owned=subObj;
        func_08075A48((i32)owned + 0x28, 2);
        rows=owned+0x18;
        rowsEnd = M2C_FIELD(rows, i32 *, 4);
        rowsWalk = M2C_FIELD(rows, i32 *, 0);
        if (rowsWalk != rowsEnd) {
            do {
                rowsWalk += 0x40;
            } while (rowsWalk != rowsEnd);
        }
        if (M2C_FIELD(rows, void **, 0) != 0) {
            func_080CFAE4(M2C_FIELD(rows,void **,0));
        }
        func_08000608(owned);
    }
    SceneContext_Destroy(obj, flags);
}
