/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b[3]; } __attribute__((packed)) FoodUiRecord;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;
typedef struct { void *p; u16 n; } UiAssetRef;
typedef struct { UiAssetRef p[4]; } UiAssetRow;
typedef struct { u16 *p; u32 n; struct { u8 q[3]; } e[0]; } UiAssetLookup;
typedef struct { u32 v; struct { u8 q[3]; } e[0]; } PackedUiItem;

extern u16 D_081005DA[];
extern u8 D_08100B68[];
extern u8 D_08100B70[];
extern u8 D_083ED9FC[];
void func_080CCE30(void *);
void *func_080005D4(u32);
void *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetTaskQueue(void *);
void *func_080CA7D4(void *, void *, void *, u32, void *, UiFlagByte);
void *func_080CB96C(void *, void *, void *, u32, void *, UiFlagByte);
void func_080CA8A0(void *);
void func_080CBB20(void *);
void func_080CAB14(void *, i32, void *, u16, i32);
void func_080CBF38(void *, i32, void *, u16, i32);
void func_080D30CC(void *, i32, void *);
void func_080D336C(void *, void *, u32, void *);
void func_080D314C(void *, void *, u32);
void func_0800EFCC(void *);
void func_0800EFE4(void *, FoodUiRecord);
void func_0800F020(void *, ArticleUiRecord);
void func_0800DC88(void *, i32);
u16 func_0800DCC0(void *);
void func_0800DF30(void *, i32);
u16 func_0800DF64(void *);
i16 func_08096A70(void *, void *);
i32 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
void DmaTransfer_CopyMemoryDma3(void *, void *, u16);

inline static u32 ReadFoodByte(FoodUiRecord *food, i32 id)
{
  func_0800DC88(food, id);
  return food->b[0];
}

inline static void SetFoodUi(FoodUiRecord *food, i32 id)
{
  func_0800DC88(food, id);
}

inline static void SetArticleUi(u8 *bytes, i32 id)
{
  func_0800DF30(bytes, id);
}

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

inline static UiAssetRow * const AsAssetRow(UiAssetRow *p)
{
  return p;
}

inline static void InitAssetRef(UiAssetRef *ref)
{
  ref->p = 0;
  ref->n = 0;
}

inline static void *AssetPointer(UiAssetRef *ref)
{
  return ref->p;
}

inline static u16 AssetSize(UiAssetRef *ref)
{
  return (ref->p) ? (ref->n) : (0);
}

/* Draws the cooking recipe screen: the Utensils and Elements panels, the eight
 * chosen item slots (food/article icons, counts and availability), then uploads
 * the selected item row's palette into OBJ palette RAM. */
void func_080984A4(u8 *ui, u16 *itemIds)
{
  int unused;
  void **palettePtr;
  PackedUiItem packedItem;
  PackedUiItem packedTmp;
  FoodUiRecord foodRecord;
  UiAssetRow assets;
  UiAssetRow assetsCopy;
  u8 scratch[4];
  UiAssetLookup lookup;
  void *allocated;
  void *itemValue;
  void *firstAsset;
  void *secondAsset;
  i32 toolIndex;
  i32 slotIndex;
  u16 *id;
  u32 *itemOut;
  u16 iconImage;
  void **vtable;
  void *palette;
  u8 *paletteHandle;
  u32 paletteIndex;
  u8 flagByte[1];
  flagByte[0] = 0;
  func_080CCE30(ui);
  ReplaceOwnedSlot((void **) (ui + 120), 0);
  ReplaceOwnedSlot((void **) (ui + 120), func_080CA7D4(func_080005D4(668), SceneContext_GetTransferQueue(ui), SceneContext_GetTaskQueue(ui), 8, D_08100B68, (UiFlagByte){flagByte[0]}));
  func_080CA8A0(*((void **) (ui + 120)));
  toolIndex = 0;
  do
  {
    if (1)
    {
      if (((*((u16 *) (ui + 816))) >> toolIndex) & 1)
      {
        func_080CAB14(*((void **) (ui + 120)), toolIndex, D_083ED9FC, D_081005DA[toolIndex], 1);
      }
      toolIndex++;
    }
  }
  while (toolIndex <= 7);
  ReplaceOwnedSlot((void **) (ui + 124), 0);
  ReplaceOwnedSlot((void **) (ui + 124), func_080CB96C(func_080005D4(812), SceneContext_GetTransferQueue(ui), SceneContext_GetTaskQueue(ui), 8, D_08100B70, (UiFlagByte){0}));
  func_080CBB20(*((void **) (ui + 124)));
  func_0800EFCC(&packedItem);
  {u32 z; ui[861] = z = 0; ui[860] = z;}
  slotIndex = 0;
  id = itemIds + 1;
  itemOut = (u32 *) (ui + 11184);
  for (; slotIndex <= 7; slotIndex++)
  {
    if (id[slotIndex])
    {
      if (id[slotIndex] <= 171)
      {
        {
          FoodUiRecord *rp = &foodRecord; u32 lo = ReadFoodByte(rp, id[slotIndex] - 1);
          u32 mid = (((u8 *) (&foodRecord))[1] << 8) | lo;
          ((void (*)(void *, u32)) func_0800EFE4)(&packedTmp, (((u8 *) (&foodRecord))[2] << 16) | mid);
        }
        packedItem.v = packedTmp.v;
        SetFoodUi((void *)&packedTmp, id[slotIndex] - 1);
        iconImage = func_0800DCC0(&packedTmp);
      }
      else
      {
        SetArticleUi(scratch, id[slotIndex] - 172);
        func_0800F020(&packedTmp, *((ArticleUiRecord *) (&scratch[0])));
        packedItem.v = packedTmp.v;
        func_0800DF30(&scratch[1], id[slotIndex] - 172);
        iconImage = func_0800DF64(&scratch[1]);
      }
      func_080CBF38(*((void **) (ui + 124)), slotIndex, D_083ED9FC, iconImage, 1);
      itemOut[slotIndex] = packedItem.v;
      if (func_08096A70(ui, &packedItem) != -1)
      {
        ui[860] |= 1 << slotIndex;
      }
      else
      {
        ui[861] = 1;
      }
    }
    else
    {
      func_0800EFCC(&packedTmp);
      itemOut[slotIndex] = packedTmp.v;
    }
  }

  InitAssetRef(&assets.p[0]);
  InitAssetRef(&assets.p[1]);
  InitAssetRef(&assets.p[2]);
  InitAssetRef(&assets.p[3]);
  palettePtr = &palette;
  vtable = *((void ***) (ui + 248));
  lookup = ((UiAssetLookup (*)(void *, u32)) vtable[3])(ui + 248, 1);
  {
    u16 entry = lookup.p[0];
    /* The zero index preserves agbcc register allocation without assuming stack offsets. */
    *AsAssetRow(&assetsCopy + (entry >> 16)) = ((UiAssetRow (*)(void *, u32)) vtable[4])(ui + 248, entry);
  }
  func_080D314C(&assetsCopy, &assetsCopy, 32);
  assets = assetsCopy;
  palette = AssetPointer(&assets.p[2]);
  paletteHandle = ui + 800;
  paletteIndex = TilePaletteManager_PalettePool_HandleToIndex(paletteHandle, *((u32 *) (paletteHandle + 4)));
  DmaTransfer_CopyMemoryDma3(*palettePtr, (void *) ((MEM_PALETTE + 0x200) + (paletteIndex * 32)), AssetSize(&assets.p[2]));
 itemOut=(void *)100; itemOut=(void *)101; itemOut=(void *)102; itemOut=(void *)103; itemOut=(void *)104; itemOut=(void *)105; itemOut=(void *)106; itemOut=(void *)107; itemOut=(void *)108;
    }
