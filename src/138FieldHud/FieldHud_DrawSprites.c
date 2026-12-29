/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 busy; u32 unk4; void *vt; u32 src; u32 dst; u32 size; } Xfer;
typedef struct { u32 unk0; i32 id; } Res;
typedef struct { u8 tiles[0x100]; Res res; u8 dirty; u8 pad[3]; Xfer xfer; } TileSpr;
typedef struct { u32 addr; u16 n; } Part;
typedef struct { Part p0, p1, p2, p3; } Bundle;
typedef struct { u16 *p; u32 unk; } Frame;
typedef struct {
    void **vt; u8 pad04[0x2C];
    void **vtB; u8 pad34[0x2C];
    Res pal; Xfer palX; u8 palDirty; u8 pad81[3];
    TileSpr t0; TileSpr t1;
    u8 frame3; u8 pad2CD[3];
    Res r3; Xfer x3; u8 d3; u8 show4; u16 frame4;
    Res pal4; Xfer x4pal; Res r4; Xfer x4; u8 d4; u8 pad335[3];
    Res r5; Xfer x5; u8 d5;
} Obj;
typedef struct { u32 y:8, affine:2, mode:2, mosaic:1, color:1, shape:2, x:9, matrix:5, size:2; u32 tile:10, priority:2, palette:4, unused:16; } Oam;
typedef union { Oam f; u64 all; } Spr;

i32 TilePaletteManager_PalettePool_HandleToIndex(Res *, i32);
i32 TilePaletteManager_TilePool_ResolveHandle(Res *, i32);
Bundle func_0805E4D4(Obj *, i32);

static inline u32 NZ(u32 v) { return (-v | v) >> 31; }
static inline int Busy(Xfer *x) { return NZ(x->busy); }
static inline void SetXfer2(Xfer *x, u32 src, u32 dst, u32 size) { x->src = src; x->dst = dst; x->size = size; }
#define SetXfer(x,s,d,n) { u32 s_ = (s); SetXfer2(x,s_,d,n); }
static inline void Submit(void *dma, Xfer *x) { ((void (*)(void *, Xfer *))(*(void ***)((u8 *)dma + 8))[4])(dma, x); }
static inline void Append(u8 *out, void *sprite) { u32 n; u8 *dst; n = *out; if (n <= 127) { dst = out + (n * 8 + 4); *(u32 *)dst = *(u32 *)sprite; *(u16 *)(dst + 4) = *(u16 *)((u8 *)sprite + 4); *out = n + 1; } }
static inline Bundle Load(void *h, u16 idx) { void **vt = *(void ***)h; Frame f = ((Frame (*)(void *, u16))vt[3])(h, idx); return ((Bundle (*)(void *, u16))vt[4])(h, *f.p); }
static inline void SetTilePal(Oam *o, i32 tile, i32 pal) { o->tile = tile; o->palette = pal; }
static inline void DrawTiles(TileSpr *t, i32 x, i32 y, i32 pal, u8 *oamBuf, void *dma) {
    Spr o;
    u32 tile;
    Res *r = &t->res;
    i32 id = r->id;
    if (NZ(id)) {
        tile = TilePaletteManager_TilePool_ResolveHandle(r, id);
        if (t->dirty) {
            int busy = Busy(&t->xfer);
            if (!busy) {
                SetXfer(&t->xfer, (u32)t->tiles, (tile << 5) + (MEM_VRAM + 0x10000), 0x100);
                Submit(dma, &t->xfer);
                t->dirty = busy;
            }
        }
        o.all = 0;
        o.f.mosaic = 1;
        o.f.shape = 1;
        o.f.size = 2;
        o.f.y = y;
        o.f.x = x;
        o.f.tile = (u16)tile;
        o.f.palette = (u16)pal;
        Append(oamBuf, &o.f);
    }
}

void func_0803C58C(Obj **arg0, i32 arg1, i32 arg2, u8 *oamBuf, void *dma) {
    Obj *obj = *arg0;
    Bundle b;
    i32 pal;
    i32 x, y, tile, pal2, id;
    Res *r;
    Spr base;

    r = &obj->pal;
    id = r->id;
    if (!NZ(id))
        return;
    pal = TilePaletteManager_PalettePool_HandleToIndex(r, id);
    if (obj->palDirty) {
        int busy = Busy(&obj->palX);
        if (!busy) {
            b = func_0805E4D4(obj, 0);
            SetXfer(&obj->palX, b.p2.addr, (pal << 5) + (MEM_PALETTE + 0x200), 0x20);
            Submit(dma, &obj->palX);
            obj->palDirty = busy;
        }
    }
    x = arg1 + 4;
    y = arg2 + 4;
    DrawTiles(&obj->t0, x, y, pal, oamBuf, dma);
    DrawTiles(&obj->t1, x + 32, y, pal, oamBuf, dma);

    base.all = 0;
    base.f.mosaic = 1;
    base.f.size = 1;
    {
        Spr o; i32 tile; i32 id; Res *r;
        r = &obj->r3;
        id = r->id;
        if (NZ(id)) {
            tile = TilePaletteManager_TilePool_ResolveHandle(r, id);
            if (obj->d3) {
                int busy = Busy(&obj->x3);
                if (!busy) {
                    b = Load(obj, obj->frame3);
                    SetXfer(&obj->x3, b.p1.addr, (tile << 5) + (MEM_VRAM + 0x10000), 0x80);
                    Submit(dma, &obj->x3);
                    obj->d3 = busy;
                }
            }
            o.all = base.all;
            o.f.y = y;
            o.f.x = x + 64;
            o.f.tile = (u16)tile;
            o.f.palette = (u16)pal;
            Append(oamBuf, &o.f);
        }
    }
    {
        Spr o;
        Res *ra, *rb;
        ra = &obj->r4;
        if (!NZ(ra->id))
            return;
        rb = &obj->pal4;
        if (!NZ(rb->id))
            return;
        o.all = base.all;
        o.f.y = y;
        o.f.x = x + 88;
        if (obj->show4) { i32 tile;
            tile = TilePaletteManager_TilePool_ResolveHandle(ra, ra->id);
            pal2 = TilePaletteManager_PalettePool_HandleToIndex(rb, rb->id);
            if (obj->d4) {
                b = Load(&obj->vtB, obj->frame4);
                if (!Busy(&obj->x4)) {
                    SetXfer(&obj->x4, b.p1.addr, (tile << 5) + (MEM_VRAM + 0x10000), 0x80);
                    Submit(dma, &obj->x4);
                }
                if (!Busy(&obj->x4pal)) {
                    SetXfer(&obj->x4pal, b.p2.addr, (pal2 << 5) + (MEM_PALETTE + 0x200), 0x20);
                    Submit(dma, &obj->x4pal);
                }
                obj->d4 = 0;
            }
            o.f.tile = (u16)tile;
            o.f.palette = (u16)pal2;
            Append(oamBuf, &o.f);
        }
        {
            i32 tile; i32 id; Res *r; r = &obj->r5;
            id = r->id;
            if (NZ(id)) {
                tile = TilePaletteManager_TilePool_ResolveHandle(r, id);
                if (obj->d5) {
                    int busy = Busy(&obj->x5);
                    if (!busy) {
                        b = Load(obj, 5);
                        SetXfer(&obj->x5, b.p1.addr, (tile << 5) + (MEM_VRAM + 0x10000), 0x80);
                        Submit(dma, &obj->x5);
                        obj->d5 = busy;
                    }
                }
                SetTilePal(&o.f, tile, pal);
                Append(oamBuf, &o.f);
            }
        }
    }
}
