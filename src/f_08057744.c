/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 w0, w4; } Spr57;
typedef struct { i16 x, y; u16 pad4; u16 tile; u16 priority; u32 effect; u8 flip; u8 pad11[3]; i32 mode; u8 mosaic; } Xform57;
typedef struct { u8 count; u8 pad[3]; u32 oam[128][2]; } OamList57;
typedef struct { i32 a, b; } PalEnt57;
i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
static inline u32 ShpOf(u32 a) { return (a << 16) >> 30; }
static inline u16 PalAt(PalEnt57 *p) { return TilePaletteManager_PalettePool_HandleToIndex((i32)p, (u32)p->b); }
static inline i32 GetEff(Xform57 *t) { return t->effect; }
static inline i32 GetMode(Xform57 *t) { return t->mode; }
static inline u8 GetMos(Xform57 *t) { return t->mosaic; }
i32 SceneContext_GetResourceQueue(i32 *);

/* Transform visible sprites and append them to the OAM list. */
void func_08057744(i32 renderer, Spr57 *sprites, i32 count, Xform57 *transform, u8 *palettes)
{
    Spr57 entry, *sprite, *end;
    i32 x, y;
    u32 width, height, shape, size, longSide, shortSide;
    OamList57 *oamList;
    u32 index;
    PalEnt57 *paletteEntry;
    u32 *oam;
    u32 paletteNumber;

    sprite = sprites;
    end = sprite + count;
    while (sprite != end) {
        entry = *sprite;
        x = ((i32)entry.w0 << 7) >> 23;
        y = *(i8 *)&entry;
        shape = ShpOf(entry.w0);
        size = entry.w0 >> 30;
        if (shape == 0) {
            height = 8 << size;
            width = height;
        } else {
            longSide = 8 << (((size + 1) >> 1) + 1);
            shortSide = 8;
            if (size != 1)
                shortSide = longSide >> 1;
            if (shape != 1) {
                height = longSide;
                width = shortSide;
            } else {
                height = shortSide;
                width = longSide;
            }
        }
        if (transform->flip & 1) {
            u32 b, m;
            x = -(x + width);
            b = ((((entry.w0 << 3) >> 31) ^ 1) & 1) << 28;
            m = 0xEFFFFFFF;
            m &= entry.w0;
            entry.w0 = m | b;
        }
        if (transform->flip & 2) {
            u32 b, m;
            y = -(y + height);
            b = ((((entry.w0 << 2) >> 31) ^ 1) & 1) << 29;
            m = 0xDFFFFFFF;
            m &= entry.w0;
            entry.w0 = m | b;
        }
        x += transform->x;
        y += transform->y;
        if (x + (i32)width > 0 && x <= 239 && y + (i32)height > 0 && y <= 159) {
            u32 xs = (x & 0x1FF) << 16;
            u32 mx = 0xFE00FFFF;
            entry.w0 = (entry.w0 & mx) | xs;
            {
                u32 ys = ((u32)y << 24) >> 24;
                u32 my = 0xFFFFFF00;
                entry.w0 = (entry.w0 & my) | ys;
            }
            paletteEntry = (PalEnt57 *)(((entry.w4 << 16) >> 28) * 8 + (u32)palettes + 8);
            paletteNumber = PalAt(paletteEntry);
            paletteNumber &= 0xF;
            paletteNumber <<= 12;
            {
                u32 mp = 0xFFFF0FFF;
                entry.w4 = (entry.w4 & mp) | paletteNumber;
            }
            {
                u32 b, m;
                b = ((((entry.w4 << 22) >> 22) + transform->tile) << 22) >> 22;
                m = 0xFFFFFC00;
                m &= entry.w4;
                entry.w4 = m | b;
            }
            {
                u32 pr = transform->priority;
                pr &= 3;
                pr <<= 10;
                {
                    u32 mq = 0xFFFFF3FF;
                    entry.w4 = (entry.w4 & mq) | pr;
                }
            }
            {
                u32 ef = GetEff(transform) & 3;
                ef <<= 10;
                {
                    u32 me = 0xFFFFF3FF;
                    entry.w0 = (entry.w0 & me) | ef;
                }
            }
            {
                u32 md = GetMode(transform) & 3;
                md <<= 8;
                {
                    u32 mm = 0xFFFFFCFF;
                    entry.w0 = (entry.w0 & mm) | md;
                }
            }
            {
                u32 mo = GetMos(transform) & 1;
                mo <<= 12;
                {
                    u32 mz = 0xFFFFEFFF;
                    entry.w0 = (entry.w0 & mz) | mo;
                }
            }
            oamList = (OamList57 *)SceneContext_GetResourceQueue((i32 *)renderer);
            index = oamList->count;
            if (index <= 127) {
                oam = oamList->oam[index];
                oam[0] = entry.w0;
                *(u16 *)(oam + 1) = *(u16 *)&entry.w4;
                oamList->count = index + 1;
            }
        }
        sprite++;
    }
}
