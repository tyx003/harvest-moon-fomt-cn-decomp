/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *SceneContext_GetDisplayRegs(void * );
void DmaTransfer_FillMemoryDma3(i32, void *, i32);
void DmaTransfer_CopyMemoryDma3(void *, void *, i32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
void func_080510AC(void *, i32, i32, i32, i32, i32, i32);
void func_0804E3D4(u32, void *, i32, i32, i32, i32, i32);
extern void *D_080F97CC, *D_080F97D4;
extern u32 D_080F97D0;
extern u16 D_080FB644[];

static inline u16 setH(u16 *t, u16 v) { *t = v; return v; }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u32 tmp[2];u32 buf[32];struct { u16 w, h; } size;} FF;
static inline void SetW(FF *fp, i32 v) { fp->size.w = v; }
static inline void DGT3(FF *fp, u32 c, i32 one) { func_0804E3D4(*(u32*)&fp->size, fp->buf, 0, 0, c, 0, one); }
static inline void DGT3Z(FF *fp, u32 c, i32 z, i32 one) { func_0804E3D4(*(u32*)&fp->size, fp->buf, 0, 0, c, z, one); }

void func_0806DFAC(u8 *obj)
{
    FF f;
    i32 zero;
    i32 i;
    i32 z;
    u32 c1, c2;
    void *bg1, *bg2;
    i32 amount;
    u8 *handle;
    struct { u16 w, h; } *ps;
    i32 one, two;
    void *bufp;
    i32 dummy;

    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0;regs[12]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0;regs[13]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0;regs[14]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0;regs[15]=*t;}}
    DmaTransfer_FillMemoryDma3(0, (void *)(MEM_VRAM + 0x7FE0), 32);
    {i32 m1; m1=-1;  bg1 = (void *)(MEM_VRAM + 0xE000);
    amount = 0x800;
    DmaTransfer_FillMemoryDma3(m1, bg1, amount);
    bg2 = (void *)(MEM_VRAM + 0xE800);
    DmaTransfer_FillMemoryDma3(m1, bg2, amount);}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0x1840;zero=HZ((u32)f.buf);regs[0]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=0x1C03;regs[7]=*t;}}
    DmaTransfer_CopyMemoryDma3(D_080F97CC, (void *)MEM_VRAM, D_080F97D0);
    DmaTransfer_FillMemoryDma3(0x30003, bg1, amount);
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[14]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[15]=*t;}}
    func_080510AC(bg2, 0, 0, 32, 3, zero, zero);
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[12]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[13]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[10]=*t;}}
    {u16 *regs=SceneContext_GetDisplayRegs(obj);{u16 *t=(u16*)f.tmp;*t=zero;regs[11]=*t;}}
    DmaTransfer_CopyMemoryDma3(D_080F97D4, (void *)MEM_PALETTE, 32);
    {
        vu16 *p = (vu16 *)(MEM_PALETTE + 0x40);
        *p = 0x3E0;
        p++;
        *p = zero;
        p++;
        *p = 0x4218;
    }
    handle = obj + 32;
    *(vu16 *)((MEM_PALETTE + 0x200) + (TilePaletteManager_PalettePool_HandleToIndex(handle, *(u32 *)(handle + 4)) << 5)) = 0x3E0;
    *(vu16 *)((MEM_PALETTE + 0x202) + (TilePaletteManager_PalettePool_HandleToIndex(handle, *(u32 *)(handle + 4)) << 5)) = zero;
    *(vu16 *)((MEM_PALETTE + 0x204) + (TilePaletteManager_PalettePool_HandleToIndex(handle, *(u32 *)(handle + 4)) << 5)) = 0x4218;
    i=0;
    ps = (void *)&f.size;
    bufp = (void *)((u8 *)f.buf + HZ((u32)dummy));
    {i32 z; z=0;
    do {
        u32 color; one=1; two=2;
        dummy=2;
        color = D_080FB644[i] + HZ((u32)&f.size);
        SetW(&f, two);
        ps->h = two;
        DGT3Z(&f, color, z, one);
        {u8 *q=obj+24+HZ(i)+HZ(two+i); DmaTransfer_CopyMemoryDma3(bufp, (void *)((MEM_VRAM + 0x10000) + ((TilePaletteManager_TilePool_ResolveHandle(q, *(u32 *)(q + 4)) + i * 4) << 5)), 128);}
        i++;
    } while (i <= 20);
    }
}
