/* HMcn semantic names: generated ABI aliases */
#define SceneContext_ConstructWithInputConfig func_080084E4
#define SoundManager_Unresolved_08008B5C func_08008B5C
#include "prelude.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u16 D_080E6FC8[];
extern u8 D_080FBC88[];
void SceneContext_ConstructWithInputConfig(void *, void *);
void SoundManager_Unresolved_08008B5C(void *, i32);
typedef struct 
{
  u16 x;
  u16 y;
} Pair;
inline static void pair(Pair *p, u16 x, u16 y)
{
  p->x = x;
  p->y = y;
}

void *func_08077020(u8 *obj)
{
  Pair buf;
  Pair size;
  u8 *q;
  pair(&buf, 30, 1);
  SceneContext_ConstructWithInputConfig(obj, &buf);
  *((u32 *) (obj + 4)) = (u32) D_080E6FC8;
  SoundManager_Unresolved_08008B5C(obj + 8, 0);
  SoundManager_Unresolved_08008B5C(obj + 12, 1);
  pair(&size, 28, 2);
  func_0804E5C8(*((u32 *) (&size)), obj + 20, 0);
  ((Pair *) (obj + 0x714))->x = 0xFFA0;
  q = obj + 0x716;
  *((u16 *)q) = 0;
  q += 2;
  *((u16 *) (q)) = 0;
  q += 4;
  *((u32 *) (q)) = 0;
  q += 4;
  *((u32 *) (q)) = 0;
  q += 4;
  *((u32 *) (q)) = 0;
  q += 4;
  *q = 1;
  q += 2;
  *((u16 *) (q)) = 0;
  *((u32 *) (obj + 0x72c)) = (u32) D_080FBC88;
  return obj;
}
