/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0805E568(u8 *, u8 *, i32, i32);
typedef struct { u16 a, b; } InitPair;
typedef struct { u16 a, b, c, d, e, pad; u32 f; u8 g, h; u16 pad2; u32 i; u8 j; } SpritePart;
inline static void SetPair(InitPair *p, u16 a, u16 b) { p->a = a; p->b = b; }
inline static void ClearSpritePart(SpritePart *p)
{
  p->a = 0; p->b = 0; p->c = 0; p->d = 0; p->e = 0; p->f = 0;
  p->g = 0; p->h = 0; p->i = 0; p->j = 0;
}
inline static void InitSprite(u8 *p, u8 *r, i32 n)
{
  func_0805E568(p, r, n, 256);
  ClearSpritePart((SpritePart *) (p + 20));
  p[48] = 0;
}
typedef struct { u32 a, b; } WordPair;
inline static void ClearWords(WordPair *p) { p->a = 0; p->b = 0; }
inline static void ClearSecondWord(WordPair *p) { p->b = 0; }
extern u8 D_080E6DCC[];
extern u8 D_080E6DD8[];
extern u8 D_082AD1F0[];
extern u8 D_084AE370[];
typedef i32 M2C_UNK; typedef i8 M2C_UNK8; typedef i16 M2C_UNK16; typedef i32 M2C_UNK32;
i32 func_080005D4(i32);
void TilePaletteManager_PalettePool_Construct(void *);
u32 TilePaletteManager_PalettePool_AllocHandle(void *);
M2C_UNK TilePaletteManager_PaletteHandleSet_Init(M2C_UNK *);
M2C_UNK TilePaletteManager_PaletteHandleSet_Destroy(M2C_UNK *, i32);
void TilePaletteManager_TilePool_Construct(void *);
u32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
M2C_UNK TilePaletteManager_TileHandleSet_Init(M2C_UNK *);
M2C_UNK TilePaletteManager_TileHandleSet_Destroy(M2C_UNK *, i32);
M2C_UNK SceneContext_ConstructWithInputConfig(void *, void *);
M2C_UNK SoundManager_Unresolved_08008B5C(void *, i32);
i32 func_08050A4C(i32, i32, i32, i32, i32, M2C_UNK *, M2C_UNK *);
void func_0805E410(void *, void *);
void *func_0805E568(u8 *, u8 *, i32, i32);

/* Builds a three-sprite object from two resource archives, with pooled
 * handles and a clamped id copied from the owner. */
void *func_0805CCB8(void *arg0, void *arg1)
{
  struct { i32 a; i32 b; i16 point[2]; } frame;
  i16 *point;
  i32 scoreOffset;
  i32 b;
  i32 zero;
  unsigned long bytezero;
  i32 allocPtr;
  u32 scoreValue;
  void *temp_r0, *temp_r0_2, *temp_r0_3;
  void *primaryArchive, *handleSlot0, *handleSlot1, *handleSlot2, *resourceSlot0, *resourceSlot1, *resourceSlot2;
  void *secondaryArchive;
  point = frame.point;

  zero = 0;
  bytezero = 0;
  SetPair((InitPair *) point, 30, 1);
  SceneContext_ConstructWithInputConfig(arg0, point);
  *((i32 *) (((i8 *) arg0) + 4)) = (i32) D_080E6DCC;
  *((void **) (((i8 *) arg0) + 8)) = arg1;
  *((i32 *) (((i8 *) arg0) + 0xC)) = 0;
  allocPtr = func_080005D4(4);
  TilePaletteManager_TileHandleSet_Init(&frame.a);
  TilePaletteManager_PaletteHandleSet_Init(&frame.b);
  *((i32 *) (((i8 *) arg0) + 0x10)) = func_08050A4C(allocPtr, 0, 0x1F, 0, *((i32 *) (((i8 *) arg0) + 0xC)), &frame.a, &frame.b);
  TilePaletteManager_PaletteHandleSet_Destroy(&frame.b, 2);
  if (1)
  {
    TilePaletteManager_TileHandleSet_Destroy(&frame.a, 2);
    SoundManager_Unresolved_08008B5C(arg0 + 0x14, 1);
    SoundManager_Unresolved_08008B5C(arg0 + 0x18, 0);
    SoundManager_Unresolved_08008B5C(arg0 - (-0x1C), 2);
    primaryArchive = arg0 + 0x20;
    func_0805E410(primaryArchive, D_082AD1F0);
  }
  secondaryArchive = arg0 + 0x50;
  func_0805E410(secondaryArchive, D_084AE370);
  InitSprite(arg0 + 0x80, primaryArchive, 0);
  InitSprite(arg0 + 0xB4, primaryArchive, 1);
  InitSprite(arg0 + 0xE8, secondaryArchive, 0);
  handleSlot0 = arg0 + 0x11C;
  TilePaletteManager_TilePool_Construct(handleSlot0);
  *((i32 *) (((i8 *) handleSlot0) + 4)) = TilePaletteManager_TilePool_AllocHandle(handleSlot0, 7);
  resourceSlot0 = arg0 + 0x124;
  TilePaletteManager_PalettePool_Construct(resourceSlot0);
  *((i32 *) (((i8 *) resourceSlot0) + 4)) = TilePaletteManager_PalettePool_AllocHandle(resourceSlot0);
  handleSlot1 = arg0 + 0x12C;
  TilePaletteManager_TilePool_Construct(handleSlot1);
  *((i32 *) (((i8 *) handleSlot1) + 4)) = TilePaletteManager_TilePool_AllocHandle(handleSlot1, 4);
  resourceSlot1 = arg0 + 0x134;
  TilePaletteManager_PalettePool_Construct(resourceSlot1);
  *((i32 *) (((i8 *) resourceSlot1) + 4)) = TilePaletteManager_PalettePool_AllocHandle(resourceSlot1);
  handleSlot2 = arg0 + 0x13C;
  TilePaletteManager_TilePool_Construct(handleSlot2);
  *((i32 *) (((i8 *) handleSlot2) + 4)) = TilePaletteManager_TilePool_AllocHandle(handleSlot2, 2);
  resourceSlot2 = arg0 + 0x144;
  scoreOffset = 0xAD0;
  TilePaletteManager_PalettePool_Construct(resourceSlot2);
  *((i32 *) (((i8 *) resourceSlot2) + 4)) = TilePaletteManager_PalettePool_AllocHandle(resourceSlot2);
  {void *w = arg0 + 0xAEC; *((i32 *) w) = (i32) D_080E6DD8; *((i32 *) (((i8 *) w) + 4)) = 0;}
  temp_r0 = arg0 + scoreOffset;
  scoreValue = ((u32) ((*((i32 *) (((i8 *) (*((void **) (((i8 *) arg0) + 8)))) + 0x2C48))) << 0xD)) >> 0xF;
  *((u32 *) (((i8 *) temp_r0) + 0)) = scoreValue;
  if (((i32) scoreValue) > 0x1869F)
  {
    if (!arg0)
    {
    }
 do { *((u32 *) (((i8 *) temp_r0) + 0)) = 0x1869FU; } while (0);
  }
  *((i16 *) (arg0 + 0x14C)) = 0;
  return arg0;
}
