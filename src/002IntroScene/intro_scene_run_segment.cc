/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
// 0x080024E0 —— RunSegment（intro_scene 每帧动画推进+绘制+DMA 上传），中文版
//
// 来源：移植自美版工程 harvest-moon-fomt-decomp 的 src/sub_080024F4.cpp
//   （美版地址 0x080024F4；美版长度 0x10E0，中文版 0x1100——CN 多 32B，
//   待 vfx 对比定位差异点后修正）
//
// 符号映射：BuildDmaTransfer->func_08008F14, sub_080D0228->malloc,
//   sub_080D0290->free, sub_080D3C0C->func_080D3378,
//   UpdateAnimationPlayback->func_0805E634, ResolveTileSlot->func_08007D54,
//   HandleToIndex->func_080074C8, GetTransferQueue->func_08008918,
//   GetSceneResQueue->func_08008928, sub_0805E9B0->func_0805E6E0,
//   sub_080035D4->func_080035E0, sub_080024F4->IntroScene_RunSegment

#include "prelude.h"
#include "gbaio.h"

inline void *operator new(unsigned long, void *ptr) { return ptr; }

extern "C" {
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
struct Elem {
 Elem(i32 source, i32 destination, i32 size) { DmaTransfer_BuildCopyDescriptor(this, source, destination, size); }
 i32 a, b, c, d;
};
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *malloc(u32);
extern void free(void *);
extern void *func_080D3378(u32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = malloc(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { new (result) Elem(*first); }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { new (first) Elem(*x); }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { free(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile Vec *)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { new (new_finish) Elem(*x); }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { new (v->end) Elem(*x); }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}
}

#define AT(p, T, o) (*(T *)((u8 *)(p) + (o)))
struct FlagW24 { i32 v; };
namespace R24 {
extern "C" {
void *memcpy(void *, const void *, u32);
i32 func_0805E634(void *);
u32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
i16 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
Vec *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetResourceQueue(void *);
void func_0805E6E0(void *, const void *, u16, void *);
void IntroScene_DrawPart(void *, i16, i16, i32) asm("func_080035E0");
}
}
struct Part24 {
 const void *data; u16 count;
 Part24(): data(0), count(0) {}
 u16 Count() const { return data ? count : 0; }
};
struct Bundle24 {
 Part24 sprites, tiles, palette, extra;
 Bundle24() {}
 Bundle24(const Bundle24 &other) { R24::memcpy(this, &other, sizeof(*this)); }
};
struct Archive24 { virtual ~Archive24(); virtual Part24 GetEntry(u32) const; virtual Bundle24 GetBundle(u32) const; };
typedef Bundle24 (*GetFn24)(const Archive24 *, u32);
struct FrameEntry24 { u16 id, duration; };
struct Controller24 {
 Archive24 *archive; Part24 sequence; u16 index, remaining; i16 step; u8 pending;
 Bundle24 GetFrame() const { return archive->GetBundle(((const FrameEntry24 *)sequence.data)[index].id); }
};
struct Animated24 {
 Controller24 controller; i32 flags; i32 x, y;
 i32 GetX() const { return x >> 16; } i32 GetY() const { return y >> 16; }
};
typedef char AnimatedSize24[sizeof(Animated24) == 32 ? 1 : -1];
struct Draw24 {
 i16 x, y; u16 palette, tile, priority; u32 effect; u8 flip, matrix; u32 mode; bool mosaic;
 Draw24(): x(0), y(0), palette(0), tile(0), priority(0), effect(0), flip(0), matrix(0), mode(0), mosaic(false) {}
};
typedef char DrawSize24[sizeof(Draw24) == 28 ? 1 : -1];
typedef char BundleSize24[sizeof(Bundle24) == 32 ? 1 : -1];
typedef char ControllerSize24[sizeof(Controller24) == 20 ? 1 : -1];
static inline void Tick24(i32 *dst, void *a) { *dst = R24::func_0805E634(a); }
static inline u32 TileP24(u8 *p) { return R24::TilePaletteManager_TilePool_ResolveHandle(p, AT(p, u32, 4)); }
#define Tile24(s, h) TileP24((s) + (h))
static inline i16 PalP24(u8 *p) { return R24::TilePaletteManager_PalettePool_HandleToIndex(p, AT(p, u32, 4)); }
#define Palette24(s, h) PalP24((s) + (h))
static inline i16 GX24(u8 *a) { return ((Animated24 *)a)->GetX(); }
static inline i16 GY24(u8 *a) { return ((Animated24 *)a)->GetY(); }
#define Position24(s, c, p) (p.x = GX24((s) + (c)), p.y = GY24((s) + (c)))
static inline Bundle24 FrameP24(u8 *self, u8 *a, u32 k) {
 Controller24 &ctl = *(Controller24 *)a; Archive24 *ar = ctl.archive; GetFn24 *vt = *(GetFn24 **)ar;
 u32 idx = ctl.index; u8 **pp = &AT(self, u8 *, k); u32 sh = idx * 4;
 return vt[4](ar, *(u16 *)(*pp + sh));
}
#define Frame24(s, c) FrameP24((s), (s) + (c), (c) + 4)
static inline void Render24(u8 *self, Bundle24 &bundle, Draw24 &params) {
 void *renderer = R24::SceneContext_GetResourceQueue(self); const void *q0 = bundle.sprites.data; const void *qq = q0; u16 m = 0; if (qq) m = bundle.sprites.count; R24::func_0805E6E0(renderer, qq, m, &params);
}
static inline Elem *MakeUp24(Elem *e, const void *p, i32 d, i32 z) { DmaTransfer_BuildCopyDescriptor(e, (i32)p, d, z); return e; }
static inline void PushC24(Elem *r, Vec *v0, const void *p, u32 val, u32 n, i32 base) { Vec *v = v0; PushBack(v, MakeUp24(r, p, (val << 5) + base, n)); }
static inline void Upload24(u8 *self, Bundle24 &bundle, u8 *q) {
 Elem *r; i32 tr[4]; r = (Elem *)tr;
 Vec *v = R24::SceneContext_GetTransferQueue(self); const void *p1 = bundle.tiles.data; u32 val = TileP24(q); PushC24(r, v, p1, val, bundle.tiles.Count(), (MEM_VRAM + 0x10000));
}
extern "C" void IntroScene_RunSegment(u8 *self) asm("func_080024E0");
extern "C" void IntroScene_RunSegment(u8 *self);
extern "C" void IntroScene_RunSegment(u8 *self) {
 Draw24 params; Bundle24 bundle; u8 *q;
 Tick24(&AT(self, i32, 0x6AA0 + 0x14), self + 0x6AA0);
 Tick24(&AT(self, i32, 0x6AC0 + 0x14), self + 0x6AC0);
 Tick24(&AT(self, i32, 0x6AE0 + 0x14), self + 0x6AE0);
 Tick24(&AT(self, i32, 0x6B00 + 0x14), self + 0x6B00);
 Tick24(&AT(self, i32, 0x6B20 + 0x14), self + 0x6B20);
 Tick24(&AT(self, i32, 0x6B40 + 0x14), self + 0x6B40);
 if (AT(self, i8, 0x6C6D) != 0) {
  bundle = Frame24(self, 0x6C20); Position24(self, 0x6C20, params); params.priority = 0;
  params.tile = Tile24(self, 0x6D08); params.palette = Palette24(self, 0x6D10); params.mosaic = true; Render24(self, bundle, params);
  Tick24(&AT(self, i32, 0x6BE0 + 0x14), self + 0x6BE0);
  bundle = Frame24(self, 0x6BE0); Position24(self, 0x6BE0, params);
  params.tile = Tile24(self, 0x6CF0); params.palette = Palette24(self, 0x6D00); Render24(self, bundle, params);
  if (AT(self, i8, 0x6C6D) == 2) {
   Tick24(&AT(self, i32, 0x6C00 + 0x14), self + 0x6C00);
   bundle = Frame24(self, 0x6C00); Position24(self, 0x6C00, params);
   params.tile = Tile24(self, 0x6CF8); params.palette = Palette24(self, 0x6D00); Render24(self, bundle, params);
  }
  R24::func_0805E634(self + 0x6C40);
  bundle = Frame24(self, 0x6C40); Position24(self, 0x6C40, params);
  params.tile = Tile24(self, 0x6D18); params.palette = Palette24(self, 0x6D20); Render24(self, bundle, params);
 }
 bundle = Frame24(self, 0x6BA0); Position24(self, 0x6BA0, params);
 params.priority = 0; params.tile = 0; params.palette = 0; params.mosaic = true; Render24(self, bundle, params);
 if (AT(self, i16, 0x6D32) > 9) {
  void *rr = R24::SceneContext_GetResourceQueue(self); u16 *src = &AT(self, u16, 0x6C64); u8 *m = (u8 *)rr + 4;
  AT(m, u16, 6) = src[0]; AT(m, u16, 14) = src[1]; AT(m, u16, 22) = src[2]; AT(m, u16, 30) = src[3];
  bundle = Frame24(self, 0x6BC0); Position24(self, 0x6BC0, params);
  params.priority = 0; params.tile = AT(self, u16, 0x6C60); params.palette = 0; params.matrix = 0;
  if (*(i16 *)src == 256 && AT(self, i16, 0x6C6A) == 256) params.mode = 0; else params.mode = 1;
  params.mosaic = true;
  Render24(self, bundle, params);
 }
 bundle = Frame24(self, 0x6AA0); Position24(self, 0x6AA0, params); params.priority = 0;
 q = self + 0x6C78; params.tile = TileP24(q); params.palette = Palette24(self, 0x6C80); params.mode = 0; params.mosaic = true;
 if ((i32)((u32)AT(self, u8, 0x6AB4) << 30) < 0) Upload24(self, bundle, q);
 Render24(self, bundle, params); R24::IntroScene_DrawPart(self, params.x, params.y, 1);
 bundle = Frame24(self, 0x6AC0); Position24(self, 0x6AC0, params); params.priority = 0;
 q = self + 0x6CB0; params.tile = TileP24(q); params.palette = Palette24(self, 0x6CB8); params.mosaic = true;
 if ((i32)((u32)AT(self, u8, 0x6AD4) << 30) < 0) Upload24(self, bundle, q);
 Render24(self, bundle, params); R24::IntroScene_DrawPart(self, params.x, params.y, 0);
 if (AT(self, i8, 0x6C6C) != 0) {
  bundle = Frame24(self, 0x6B40); Position24(self, 0x6B40, params); params.priority = 0;
  q = self + 0x6CC0; params.tile = TileP24(q); params.palette = Palette24(self, 0x6CC8); params.mosaic = true;
  if ((i32)((u32)AT(self, u8, 0x6B54) << 30) < 0) Upload24(self, bundle, q);
  Render24(self, bundle, params); if ((u16)params.y == 148) R24::IntroScene_DrawPart(self, params.x, 148, 0);
  Position24(self, 0x6B60, params); Render24(self, bundle, params);
  if ((u16)params.y == 148) R24::IntroScene_DrawPart(self, params.x, 148, 0);
 }
 bundle = Frame24(self, 0x6AE0); params.x = AT(self, Animated24, 0x6AE0).GetX() - AT(self, u16, 0x6D30); params.y = AT(self, Animated24, 0x6AE0).GetY(); params.priority = 0;
 q = self + 0x6C88; params.tile = TileP24(q); params.palette = Palette24(self, 0x6C90); params.mosaic = true;
 if ((i32)((u32)AT(self, u8, 0x6AF4) << 30) < 0) Upload24(self, bundle, q);
 Render24(self, bundle, params); R24::IntroScene_DrawPart(self, params.x, params.y, 2);
 bundle = Frame24(self, 0x6B00); Position24(self, 0x6B00, params); params.priority = 0;
 q = self + 0x6C98; params.tile = TileP24(q); params.palette = Palette24(self, 0x6CA0); params.mosaic = true;
 if ((i32)((u32)AT(self, u8, 0x6B14) << 30) < 0) Upload24(self, bundle, q);
 Render24(self, bundle, params); R24::IntroScene_DrawPart(self, params.x, params.y, 2);
 bundle = Frame24(self, 0x6B20); Position24(self, 0x6B20, params); params.priority = 0;
 q = self + 0x6CA8; params.tile = TileP24(q); params.palette = Palette24(self, 0x6CC8); params.mosaic = true;
 if ((i32)((u32)AT(self, u8, 0x6B34) << 30) < 0) Upload24(self, bundle, q);
 Render24(self, bundle, params); R24::IntroScene_DrawPart(self, params.x, params.y, 2);
}
