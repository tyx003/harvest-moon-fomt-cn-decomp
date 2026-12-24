/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { void *p; u16 n; } E8;
typedef struct { E8 e[4]; } S32b;
typedef struct { S32b s; u32 x; } S32b2;
typedef struct { i16 x, y; } P4;
i32 SceneContext_GetDisplayRegs(i32 *);
void DmaTransfer_FillMemoryDma3(i32, i32, i32);
void DmaTransfer_CopyMemoryDma3(i32, i32, i32);
void func_080510AC(u16 *, u32, u32, u32, u32, u32, u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
u32 TilePaletteManager_TilePool_ResolveHandle(i32, u32);
void func_085AD3D8(u32, void *, u32, u32, u32, u32, u32);
void func_0804E3D4(u32, void *, u32, u32, u32, u32, u32);
void func_0804E5C8(u32, void *, u32);
void *func_080D314C(void *, const void *, u32);
void *func_0805E4D4(void *, void *, u32);
extern u8 D_08101060[]; extern u8 D_08100B50[];
typedef void (*Ctor3964)(void *, void *, u32);
#define SETREG(off, val) { i16 *q = (i16 *)SceneContext_GetDisplayRegs((i32 *)o); v = (val); q[off] = (val); }
static inline E8 *InitEntry(E8 *e){if(e){e->p=0;e->n=0;}return e;}
static inline S32b *CopyAggregate(S32b *out,const S32b *in){*out=*in;return out;}
typedef union { u32 word; u16 half[2]; } Sz98;
static inline void Fill98(u32 sz, u8 *b) { func_0804E5C8(sz, b, 0); }
static inline void Draw98(u32 sz, u8 *b, u32 c, u32 one) { func_0804E3D4(sz, b, 0, 0, c, 0, one); }
static inline i32 Hdl98(u8 *p){return TilePaletteManager_PalettePool_HandleToIndex((i32)p,*(u32*)(p+4));}
static inline u16 ASz(E8 *e){return e->p?e->n:0;}
#define CPE(e, base, slot) { void *s_ = (e)->p; DmaTransfer_CopyMemoryDma3((i32)s_, (base) + ((slot) << 5), ASz(e)); }
#define CPF(e, base, slot) { E8 *e_ = (e); void *s_ = e_->p; DmaTransfer_CopyMemoryDma3((i32)s_, (base) + ((slot) << 5), ASz(e_)); }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u32 Res98(u8 *p){return TilePaletteManager_TilePool_ResolveHandle((i32)p,*(u32*)(p+4));}
static inline void CopyEntry(E8 *e,u8 *handle,i32 mode){i32 src,dst,n;src=(i32)e->p;if(mode)dst=(TilePaletteManager_TilePool_ResolveHandle((i32)handle,*(u32*)(handle+4))<<5)+(MEM_VRAM + 0x10000);else dst=(TilePaletteManager_PalettePool_HandleToIndex((i32)handle,*(u32*)(handle+4))<<5)+(MEM_PALETTE + 0x200);n=e->p?e->n:0;DmaTransfer_CopyMemoryDma3(src,dst,n);}
void func_08097AC8(u8 *o0)
{
    S32b *ap; E8 *ep;
    i32 pd1,pd2,pd3;u8 *o;
    volatile i16 v;
    S32b a;
    S32b2 b;
    u8 tmp[0x80];
    Sz98 p1;
    Sz98 p2;
    i32 i, j, k,z; i32 next;u8 *handle;
    u32 t;u32 t2;
    u8 c; i32 one,two; S32b2 *bp; u32 *entriesPtr;
    o = o0 + HZ(o0);
    SETREG(0xA, 0) SETREG(0xB, 0) SETREG(0xC, 0) SETREG(0xD, 0) SETREG(0xE, 0) SETREG(0xF, 0)
    DmaTransfer_FillMemoryDma3(0, MEM_VRAM, 0x8000);
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xE000), 0x800);
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xF800), 0x800);
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xF000), 0x800);
    {i16 *q;q=(i16*)SceneContext_GetDisplayRegs((i32*)o);v=0x1E40;z=0;*q=0x1E40;} SETREG(7, 0x1C43) SETREG(6, 0x1F41) SETREG(5, 0x1E42)
    DmaTransfer_CopyMemoryDma3(*(i32 *)0x080F97CC, MEM_VRAM, *(i32 *)0x080F97D0);
    DmaTransfer_FillMemoryDma3(0x30003, (MEM_VRAM + 0xE000), 0x800);
    func_080510AC((u16 *)(MEM_VRAM + 0xF800),z,z,0x20,3,z,z);
    DmaTransfer_CopyMemoryDma3(*(i32 *)0x080F97D4, MEM_PALETTE, 0x20);
    *(u16 *)(MEM_PALETTE + 0x40) = 0x3E0;
    *(u16 *)(MEM_PALETTE + 0x42) = z;
    *(u16 *)(MEM_PALETTE + 0x44) = 0x4218;
    { u32 kk; kk = 0x15C;
    DmaTransfer_FillMemoryDma3(-1, (i32)(o + 0x2BD0), 0x800);
    { u16 tt = 0x2100;
    for (i = 0; i < 8; i++) {
        j = 0; { i32 i2 = i * 2; u32 r4, r5;
        for (; j < 20; j++) {
            ((u16 (*)[32])(o + 0x2BD4))[r4 = i2 + 4][j] = tt + j;
            ((u16 (*)[32])(o + 0x2BD4))[r5 = i2 + 5][j] = tt + 20 + j;
        } }
        tt += 40;
    } }
    DmaTransfer_CopyMemoryDma3((i32)(o + 0x2BD0), (MEM_VRAM + 0xF000), 0x800);
    DmaTransfer_CopyMemoryDma3(0x084D6C38, (MEM_VRAM + 0x10000) + (Res98(o + 0x310) << 5), 0x1C0);
    InitEntry(&a.e[0]); InitEntry(&a.e[1]); InitEntry(&a.e[2]); InitEntry(&a.e[3]);
    { u8 *q = o + 0x158; void *obj = *(void **)q; void **vt = *(void ***)obj;
    { u32 ix = *(u16 *)(q + 12) * 4; u32 ent = *(u16 *)(*(u32 *)(o + kk) + ix); { u32 off = (ent >> 16) + 36; ((Ctor3964)vt[4])((u8 *)&v + off, obj, ent); } } }
    bp = &b;
    func_080D314C(bp, bp, 0x20);
    a = b.s;
    CPE(&a.e[2], (MEM_PALETTE + 0x200), Hdl98(o + 0x2E8));
    func_0805E4D4(bp, o + 0xC8, 0);
    a = b.s;
    CPE(&a.e[2], (MEM_PALETTE + 0x200), Hdl98(o + 0x2F8));
    CPE(&a.e[1], (MEM_VRAM + 0x10000), Res98(o + 0x2F0));
    DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0x10000) + (Res98(o + 0x300) << 5), 0x700);
    k = 0;
    for (; k <= 10; k++) {
        { c = D_08100B50[k * 2]; ((u8 *)&v)[0] = c;
        if (c != 0) {
            ((u8 *)&v)[1] = D_08100B50[k * 2 + 1];
            one=1;
            { u16 *pp = p1.half; two=2; pp[0] = two; p1.half[1] = two; Fill98(*(u32 *)pp, tmp); }
            { u16 *pp = p2.half; u16 col = (((u8 *)&v)[0] << 8) | ((u8 *)&v)[1]; pp[0] = two; p2.half[1] = two; Draw98(*(u32 *)pp, tmp, col, one); }
            DmaTransfer_CopyMemoryDma3((i32)tmp, (MEM_VRAM + 0x10000) + ((Res98(o + 0x300) + k * 4 + HZ(two + k)) << 5), 0x80);
        } }
    }
    handle=o+0x308;*(u16 *)((MEM_PALETTE + 0x200) + (TilePaletteManager_PalettePool_HandleToIndex((i32)handle, *(u32 *)(handle+4)) << 5)) = 0x3E0;
    *(u16 *)((MEM_PALETTE + 0x202) + (TilePaletteManager_PalettePool_HandleToIndex((i32)handle, *(u32 *)(handle+4)) << 5)) = 0;
    *(u16 *)((MEM_PALETTE + 0x204) + (TilePaletteManager_PalettePool_HandleToIndex((i32)handle, *(u32 *)(handle+4)) << 5)) = 0x4218;
}}
