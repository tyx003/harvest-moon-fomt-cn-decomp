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
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;
typedef struct { void *p; u16 n; } UiAssetRef;
typedef struct { UiAssetRef p[4]; } UiAssetRow;
typedef struct { u16 *p; u32 n; } UiAssetLookup;

extern u16 D_081005DA[];
extern u8 D_08100B68[];
extern u8 D_083ED9FC[];
extern u8 D_08100B95[];
void func_080CCE30(void *);
void *func_080005D4(u32);
void *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetTaskQueue(void *);
void *func_080CA7D4(void *, void *, void *, u32, void *, UiFlagByte);
void func_080CA8A0(void *);
void func_080CAB14(void *, i32, void *, u16, i32);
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
inline static UiAssetRow * const AsAssetRow(UiAssetRow *p) { return p; }
inline static void InitAssetRef(UiAssetRef *ref) { ref->p = 0; ref->n = 0; }
inline static void *AssetPointer(UiAssetRef *ref) { return ref->p; }
inline static u16 AssetSize(UiAssetRef *ref) { return (ref->p) ? (ref->n) : (0); }
inline static void Prep98(u16 *hp, u16 w, u16 h) { hp[0] = w; hp[1] = h; }
inline static i32 Res98(u8 *p) { return TilePaletteManager_TilePool_ResolveHandle(p, *(u32 *)(p + 4)); }
inline static i32 Hdl98(u8 *p) { return TilePaletteManager_PalettePool_HandleToIndex(p, *(u32 *)(p + 4)); }
typedef union { u32 word; u16 half[2]; } Sz98;
inline static void Prep98s(Sz98 *s, u16 w, u16 h) { s->half[0] = w; s->half[1] = h; }
inline static u16 First98(UiAssetLookup *l) { return l->p[0]; }
inline static void Fill98(u32 sz, u8 *b) { func_0804E5C8(sz, b, 0); }
inline static void Draw98(u32 sz, u8 *b, u32 c, u32 one) { func_0804E3D4(sz, b, 0, 0, c, 0, one); }

void func_080987B0(u8 *ui)
{
  UiAssetRow assets;
  UiAssetRow assetsCopy;
  u8 pad[4];
  u8 tiles[128];
  UiAssetLookup lookup;
  Sz98 sz0;
  Sz98 sz1;
  void **vtable;
  void *p;
  i32 toolIndex;
  i32 pdx0;
  i32 pdx1;
  i32 pdx2;
  i32 pdx3;
  i32 pdx4;
  i32 pdx5;
  i32 pdx6;
  i32 pdx7;
  i32 pdi0; i32 pdi1; i32 i, j, one;
  u8 *ab;
  u8 *h;
  u8 flagByte[1];
  {void *t = pad;} flagByte[0] = 0;
  func_080CCE30(ui);
  ReplaceOwnedSlot((void **) (ui + 120), 0);
  ReplaceOwnedSlot((void **) (ui + 120), func_080CA7D4(func_080005D4(668), SceneContext_GetTransferQueue(ui), SceneContext_GetTaskQueue(ui), 8, D_08100B68, (UiFlagByte){flagByte[0]}));
  func_080CA8A0(*((void **) (ui + 120)));
  toolIndex = 0;
  do
  {
    if (((*((u16 *) (ui + 816))) >> toolIndex) & 1)
      func_080CAB14(*((void **) (ui + 120)), toolIndex, D_083ED9FC, D_081005DA[toolIndex], 1);
    toolIndex++;
  }
  while (toolIndex <= 7);
  ReplaceOwnedSlot((void **) (ui + 124), 0);
  InitAssetRef(&assets.p[0]);
  InitAssetRef(&assets.p[1]);
  InitAssetRef(&assets.p[2]);
  InitAssetRef(&assets.p[3]);
  vtable = *((void ***) (ui + 248));
  lookup = ((UiAssetLookup (*)(void *, u32)) vtable[3])(ui + 248, 1);
  {
    u16 entry = ((UiAssetLookup *)((u8 *)&assets + 196))->p[0];
    u32 offset = (entry >> 16) + 32;
    *AsAssetRow((UiAssetRow *) (((u8 *) (&assets)) + offset)) = ((UiAssetRow (*)(void *, u32)) vtable[4])(ui + 248, entry);
  }
  func_080D314C(&assetsCopy, &assetsCopy, 32);
  assets = assetsCopy;
  p = AssetPointer(&assets.p[2]);
  DmaTransfer_CopyMemoryDma3(p, (MEM_PALETTE + 0x200) + (Hdl98(ui + 800) << 5), AssetSize(&assets.p[2]));
  func_0805E4D4(&assetsCopy, ui + 200, 0);
  assets = assetsCopy;
  p = AssetPointer(&assets.p[2]);
  DmaTransfer_CopyMemoryDma3(p, (MEM_PALETTE + 0x200) + (Hdl98(ui + 760) << 5), AssetSize(&assets.p[2]));
  p = AssetPointer(&assets.p[1]);
  DmaTransfer_CopyMemoryDma3(p, (MEM_VRAM + 0x10000) + (Res98(ui + 752) << 5), AssetSize(&assets.p[1]));
  DmaTransfer_FillMemoryDma3(0, (MEM_VRAM + 0x10000) + (Res98(ui + 768) << 5), 0x700);
  i = 0;
  ab = (u8 *)&assets;
  one = 1;
  for (; i < 5; i++)
  {
    for (j = 0; j < 5; j++)
    {
      u16 c;
      ab[0] = D_08100B95[(i + 8) * 11 + j * 2];
      ab[1] = D_08100B95[(i + 8) * 11 + j * 2 + 1];
      Prep98s(&sz0, 2, 2); Fill98(sz0.word, tiles);
      c = (ab[0] << 8) | ab[1];
      Prep98(sz1.half, 2, 2); Draw98(*(u32 *)sz1.half, tiles, c, one);
          DmaTransfer_CopyMemoryDma3(tiles, (MEM_VRAM + 0x10000) + ((Res98(ui + 768) + i * 20 + j * 4) << 5), 128);
    }
  }
  h = ui + 776;
  *(u16 *)((MEM_PALETTE + 0x200) + (Hdl98(h) << 5)) = 0x3e0;
  *(u16 *)((MEM_PALETTE + 0x202) + (Hdl98(h) << 5)) = 0;
  *(u16 *)((MEM_PALETTE + 0x204) + (Hdl98(h) << 5)) = 0x4218;
    }
