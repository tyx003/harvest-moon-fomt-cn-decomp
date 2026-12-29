/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef union { u32 word; u8 bytes[4]; } TilemapPos;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b[3]; } __attribute__((packed)) FoodUiRecord;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;
typedef struct { void *p; u16 n; } UiAssetRef;
typedef struct { UiAssetRef p[4]; } UiAssetRow;
typedef struct { u16 *p; u32 n; struct { u8 q[3]; } e[0]; } UiAssetLookup;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern u8 D_08100B78[];
extern u8 D_08100B84[];
extern u8 D_08100B88[];
extern u8 D_084D6C38[];
extern u8 D_083ED9FC[];
extern u8 D_08118A44[];
void func_080CCE30(void *);
void *func_080005D4(u32);
void *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetTaskQueue(void *);
void *func_080CA7D4(void *, void *, void *, u32, void *, UiFlagByte);
void *func_080CB96C(void *, void *, void *, u32, void *, UiFlagByte);
void func_080CA8A0(void *);
void func_080CBB20(void *);
void func_080CAB14(void *, i32, void *, u16, i32);
u8 func_0800F04C(void *);
i32 func_0800F07C(void *);
void func_0800F084(void *, void *);
u8 func_0800F0C8(void *);
u16 func_0800DCC0(void *);
u16 func_0800DF64(void *);
void func_080D30CC(void *, i32, void *);
void *func_080D314C(void *, const void *, u32);
void func_0805E4D4(void *, void *, u32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *, u32);
void DmaTransfer_CopyMemoryDma3(void *, u32, u32);
void DmaTransfer_FillMemoryDma3(i32, u32, u32);
void func_0804E5C8(u32, void *, u32);
void func_0804E3D4(u32, void *, u32, u32, u32, u32, u32);

inline static void ReplaceOwnedSlot(void **slot, void *value)
{
  void *old;
  if (value != (*slot))
  {
    old = *slot;
    if (old)
      func_080D30CC(old, 3, (*((void ***) (((u8 *) old) + 528)))[2]);
  }
  *slot = value;
}
inline static void InitAssetRef(UiAssetRef *ref) { ref->p = 0; ref->n = 0; }
#define AssetPointer(ref) ({ UiAssetRef *r_ = (ref); r_->p; })
#define AssetSize(ref) ({ UiAssetRef *r_ = (ref); (r_->p) ? (r_->n) : 0; })
inline static i32 Res98(u8 *p) { return TilePaletteManager_TilePool_ResolveHandle(p, *(u32 *)(p + 4)); }
inline static i32 Hdl98(u8 *p) { return TilePaletteManager_PalettePool_HandleToIndex(p, *(u32 *)(p + 4)); }
typedef union { u32 word; u16 half[2]; } Sz98;
inline static u16 First98(UiAssetLookup *l) { return l->p[0]; }
inline static void Fill98(u32 sz, u8 *b) { func_0804E5C8(sz, b, 0); }
inline static void Draw98(u32 sz, u8 *b, u32 c, u32 one) { func_0804E3D4(sz, b, 0, 0, c, 0, one); }
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
i32 func_080D30D0(void*,void*,u16,TargetFn);
inline static void GetFrame(UiAssetRow *f, u8 *a, u8 *root, i32 off)
{
  void *v; void **vt; u32 idx; u8 *data;
  v = *(void **)a; vt = *(void ***)v; idx = (u32)(*(u16 *)(a + 12)) * 4;
  data = *(u8 **)(root + off);
  func_080D30D0(f, v, *(u16 *)(data + idx), *(TargetFn *)(vt + 4));
}

void func_08099120(u8 *ui)
{
  FoodUiRecord food;
  UiAssetRow assets;
  UiAssetRow assetsCopy;
  u8 pad[4];
  u8 tiles[128];
  struct { u8 b; struct { u8 q[3]; } e[0]; } article;
  UiAssetLookup lookup;
  Sz98 sz0;
  Sz98 sz1;
  void **vtable;
  i32 i, j, one; i32 two;
  u8 *h;
  UiFlagByte flagByte = {0};
  {void *t = pad;}
  func_080CCE30(ui);
  ReplaceOwnedSlot((void **) (ui + 120), 0);
  ReplaceOwnedSlot((void **) (ui + 120), func_080CA7D4(func_080005D4(668), SceneContext_GetTransferQueue(ui), SceneContext_GetTaskQueue(ui), 8, D_08100B78, flagByte));
  func_080CA8A0(*((void **) (ui + 120)));
  {
    for (i = 0; i <= 7; i++)
    {
      u8 *entry = ui + 0x2bb0 + i * 4;
      if (!func_0800F04C(entry))
      {
        u16 icon;
        if (!func_0800F07C(entry))
        {
          func_0800F084(&food, entry);
          icon = func_0800DCC0(&food);
        }
        else
        {
          article.b = func_0800F0C8(entry);
          icon = func_0800DF64(&article);
        }
        func_080CAB14(*((void **) (ui + 120)), i, D_083ED9FC, icon, 1);
      }
    }
  }
  ReplaceOwnedSlot((void **) (ui + 124), 0);
  ReplaceOwnedSlot((void **) (ui + 124), func_080CB96C(func_080005D4(812), SceneContext_GetTransferQueue(ui), SceneContext_GetTaskQueue(ui), 8, D_08100B84, (UiFlagByte){0}));
  func_080CBB20(*((void **) (ui + 124)));
  DmaTransfer_CopyMemoryDma3(D_084D6C38, (MEM_VRAM + 0x10000) + (Res98(ui + 784) << 5), 448);
  InitAssetRef(&assets.p[0]);
  InitAssetRef(&assets.p[1]);
  InitAssetRef(&assets.p[2]);
  InitAssetRef(&assets.p[3]);
  GetFrame(&assetsCopy, ui + 456, ui, 460);
  func_080D314C(&assetsCopy, &assetsCopy, 32);
  assets = assetsCopy;
  DmaTransfer_CopyMemoryDma3(AssetPointer(&assets.p[2]), (MEM_PALETTE + 0x200) + (Hdl98(ui + 744) << 5), AssetSize(&assets.p[2]));
  vtable = *((void ***) (ui + 248));
  lookup = ((UiAssetLookup (*)(void *, u32)) vtable[3])(ui + 248, 1);
  {
    /* ABI: ROM parity keeps this 32-bit shift by 32; the resulting UB is intentional. */
    u32 loff = ((u32)vtable >> 32) + 204;
    u16 entry = ((UiAssetLookup *)((u8 *)&food + loff))->p[0];
    assetsCopy = ((UiAssetRow (*)(void *, u32)) vtable[4])(ui + 248, entry);
  }
  func_080D314C(&assetsCopy, &assetsCopy, 32);
  assets = assetsCopy;
  DmaTransfer_CopyMemoryDma3(AssetPointer(&assets.p[2]), (MEM_PALETTE + 0x200) + (Hdl98(ui + 800) << 5), AssetSize(&assets.p[2]));
  func_0805E4D4(&assetsCopy, ui + 200, 0);
  assets = assetsCopy;
  DmaTransfer_CopyMemoryDma3(AssetPointer(&assets.p[2]), (MEM_PALETTE + 0x200) + (Hdl98(ui + 760) << 5), AssetSize(&assets.p[2]));
  DmaTransfer_CopyMemoryDma3(AssetPointer(&assets.p[1]), (MEM_VRAM + 0x10000) + (Res98(ui + 752) << 5), AssetSize(&assets.p[1]));
  DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0x10000) + (Res98(ui + 768) << 5), 0x700);
  for (j = 0; j <= 10; j++)
  {
    u8 c0 = D_08100B88[j * 2];
    food.b[0] = c0;
    if (c0)
    {
      u8 c1;
      u16 col;
      c1 = D_08100B88[j * 2 + 1];
      food.b[1] = c1;
      { u16 *pp = sz0.half; two = 2; one = 1; pp[0] = two; sz0.half[1] = two; Fill98(*(u32 *)pp, tiles); }
      col = (((u32)food.b[0] << 8) | food.b[1]) + (((u32)j & 1) >> 1);
      { u16 *pp = sz1.half; pp[0] = two; sz1.half[1] = two; Draw98(*(u32 *)pp, tiles, col, one); }
      DmaTransfer_CopyMemoryDma3(tiles, (MEM_VRAM + 0x10000) + ((Res98(ui + 768) + j * 4) << 5), 0x80);
    }
  }
  h = ui + 776;
  *(u16 *)((MEM_PALETTE + 0x200) + (Hdl98(h) << 5)) = 0x3e0;
  *(u16 *)((MEM_PALETTE + 0x202) + (Hdl98(h) << 5)) = 0;
  *(u16 *)((MEM_PALETTE + 0x204) + (Hdl98(h) << 5)) = 0x4218;
  DmaTransfer_FillMemoryDma3(0x30003, (u32)(ui + 0x2bd0), 768);
  {
  i32 i = 0;
  u8 *t = D_08118A44; u16 v = 0x101c;
  do
  {
    u8 *q; u32 x, y; u16 *left, *right;
    i++;
    q = (u8 *)(((i * 4) | HZ(i)) + (u32)t);
    x = q[0]; y = q[1];
    { u32 o = (x + 1) << 1; u32 yy = y * 64; o += 0x2bd0; right = (u16 *)((yy + o) + (u32)ui); }
    { u32 o = x * 2 + 0x2bd0; left = (u16 *)((y * 64 + o) + (u32)ui); }
    { i32 j = 1;
    do { *left = v; *right = v; right += 32; left += 32; j--; } while (j >= 0); }
  } while (i <= 7);
  }
  {
    u16 e = 8; u16 *row = (u16 *)(ui + 0x2bec); u16 two = 2; i32 j;
    j = 11;
    do { row[0] = e; row[1] = two; row += 32; j--; } while (j >= 0);
  }
    }
