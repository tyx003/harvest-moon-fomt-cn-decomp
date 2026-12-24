/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 busy; u32 unk4; void *vt; u32 src; u32 dst; u32 size; } Xfer;
typedef struct { u32 addr; u16 n; } Part;
typedef struct { Part p0, p1, p2, p3; } Bundle;
typedef struct { void *owner; u8 *seq; u32 x8; u16 index; } Anim;
typedef struct { u32 y:8, affine:2, mode:2, mosaic:1, color:1, shape:2, x:9, matrix:5, size:2; u32 tile:10, priority:2, palette:4, unused:16; } Oam;
typedef union { Oam f; u64 all; } Spr;
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
void SoundManager_PlaySongById(i32,i32);
i32 func_0803BC44(void *,i32,void *,i32);
void func_0804E5C8(u32,void *,i32);
void func_0804E718(u32,void *,i32,i32,i32);
u32 func_0805E634(void *);
extern i32 D_080F1290[];
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define B(p,o) (*(u8 *)((u8 *)(p)+(o)))
#define P(p,o) (*(u8 **)((u8 *)(p)+(o)))
#define W(p,o) (*(i32 *)((u8 *)(p)+(o)))
static inline void Submit(void *dma, Xfer *x) { ((void (*)(void *, Xfer *))(*(void ***)((u8 *)dma + 8))[4])(dma, x); }
static inline void SetXfer(Xfer *x, u32 src, u32 dst, u32 size) { x->src = src; x->dst = dst; x->size = size; }
static inline void Append(u8 *out, void *sprite) { u32 n; u8 *dst; n = *out; if (n <= 127) { dst = out + (n * 8 + 4); *(u32 *)dst = *(u32 *)sprite; *(u16 *)(dst + 4) = *(u16 *)((u8 *)sprite + 4); *out = n + 1; } }
static inline Bundle GetFrame(Anim *a, u8 *pa) { void *owner; void **vt; u16 id; owner = *(void **)(pa + 0x20); vt = *(void ***)owner; { u32 off = a->index * 4; id = *(u16 *)(*(u8 **)(pa + 0x24) + off); } return ((Bundle (*)(void *, u16))vt[4])(owner, id); }
#define PAL(b) ({ u8 *r_ = (b) + 48; TilePaletteManager_PalettePool_HandleToIndex(r_, W(r_, 4)); })
static inline u32 PartSize(Part *pt) { u32 n; if (pt->addr) n = pt->n; else n = 0; return n; }
static inline void DrawPart(u8 *p, u32 x, i32 pal, u8 *out, void *queue) {
    Bundle b; Spr o; u32 dirty; Anim *a = (Anim *)(p + 0x20);
    dirty = (u32)(func_0805E634(a) << 30) >> 31;
    b = GetFrame(a, p);
    if (dirty) {
        u32 src = b.p1.addr; i32 tile = TilePaletteManager_TilePool_ResolveHandle(p, W(p, 4)); u32 size = PartSize(&b.p1);
        {Xfer *xx = (Xfer *)(p + 8); SetXfer(xx, src, (tile << 5) + (MEM_VRAM + 0x10000), size);
        Submit(queue, xx);}
    }
    o.all = *(u64 *)b.p0.addr;
    o.f.x += x;
    o.f.y += 150;
    o.f.palette = (u16)pal;
    o.f.tile = (u16)TilePaletteManager_TilePool_ResolveHandle(p, W(p, 4));
    o.f.mosaic = 1;
    Append(out, &o.f);
}
static inline void UploadPal(u8 *base, void *queue) {
    u32 src, addr, size; Bundle frame; u8 *p = P(base, 80);
    frame = GetFrame((Anim *)(p + 0x20), p);
    src = frame.p2.addr; addr = PAL(base);
    size = PartSize(&frame.p2);
    {Xfer *xx = (Xfer *)(base + 56); SetXfer(xx, src, (addr << 5) + (MEM_PALETTE + 0x200), size);
    Submit(queue, xx);}
}
i32 func_0803BDBC(u8 *obj, u8 *input, u8 *out, i32 arg3, void *queue, i32 arg5, i32 sound) {
    u32 point, point2; Spr text;
    i32 result, changed; u8 *q; u32 i, x, flags; i32 pal; u8 *base; u16 keys;
    result = func_0803BC44(obj, arg3, queue, arg5);
    if (result < 0) {} else if (result <= 2) {} else if (result == 3) {
        changed = 0;
        if (B(obj, 15)) {
            keys = *(u16 *)(input + 8);
            {u32 k = keys + ((u32)keys>>31>>1);
            if (((u32)(k << 26) >> 31) | ((u32)(k << 27) >> 31)) {
                if (k & 32) { if (B(obj, 12) == 0) B(obj, 12) = 6; else B(obj, 12)--; }
                else if (k & 16) { if (B(obj, 12) == 6) B(obj, 12) = changed; else B(obj, 12)++; }
                if (sound) SoundManager_PlaySongById(sound, 203);
                changed = D_080F1290[B(obj, 12)]; B(obj, 14) = 20;
            } else if ((keys & 1) && sound) SoundManager_PlaySongById(sound, 197);}
        }
        if (B(obj, 13)) {
            UploadPal(P(obj, 8), queue);
            changed = D_080F1290[B(obj, 12)]; B(obj, 13) = 0;
        }
        if (--B(obj, 14) == 0) B(obj, 14) = 40;
        if (B(obj, 14) <= 19) {
            u8 *base = P(obj, 8); u32 x = B(obj, 12) * 16 + 16;
            DrawPart(({u8 *pp = P(base, 80); pp + ((u32)pp >> 31 >> 1);}), x, PAL(base), out, queue);
        }
        {u8 *base = P(obj, 8); u32 i;
        for (i = 0; i <= 6; i++) {
            u8 *p = P(base, 84 + i * 4);
            DrawPart(p + ((u32)p >> 31 >> 1), i * 16 + 16, PAL(base), out, queue);
        }}
        base = P(obj, 8);
        if (changed) {
            { u16 *pt = (u16 *)&point; u16 c12 = 12, c2 = 2; pt[0] = c12; pt[1] = c2; } func_0804E5C8(point, base + 116, 0);
            { u16 *pt = (u16 *)&point2; pt[0] = 12; pt[1] = 2; } func_0804E718(point2, base + 116, 0, 0, changed);
        }
        pal = PAL(base);
        {i32 t_ = -changed | changed; q = base + 112; flags = (u32)t_ >> 31;}
        text.all = 0; text.f.size = 2; text.f.shape = 1;
        text.f.palette = (u16)pal;
        text.f.y = 142; text.f.mosaic = 1;
        {u8 *b116; for (i = 0; i <= 2; i++) {
            u32 tile; u8 *pp = (u8 *)((u32)(i * 8) + (u32)q) + 0x304;
            tile = TilePaletteManager_TilePool_ResolveHandle(pp, W(pp, 4));
            if (flags) {
                u32 j, k, k4;
                b116 = base + 116;
                for (j = 0, k = i * 2 + HZ(i), k4 = i * 4 + HZ(i); j <= 1; j++) { u32 sz = 128; Xfer *xf = (Xfer *)((u8 *)(q + 0x31c) + ((k4 + k) * 8 + j * 24)); SetXfer(xf, (u32)(b116 + (k + j * 6) * 64), ((tile + j * 4) << 5) + (MEM_VRAM + 0x10000), sz); Submit(queue, xf); }
            }
            text.f.tile = (u16)tile;
            text.f.x = i * 32 + 136;
            Append(out, &text.f);
        }}
    }
     changed=100; changed=101; changed=102; changed=103; changed=104; changed=105; changed=106;
    return result;
}
