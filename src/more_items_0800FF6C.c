// 0x0800FF6C-0x0801002C（0xC0）—— rucksack 物品模型（more_items 段）
//
// 来源：美版 harvest-moon-fomt-decomp 的 8 个函数，中文版地址 = 美版 - 0x34：
//   0x0800FF6C  sub_0800FFA0  （美版 0x0800FFA0）物品初始化，0x234 -> 5 个位域
//   0x0800FFB0  sub_0800FFE4  return *arg0;
//   0x0800FFB4  sub_0800FFE8  return arg0 + 4;
//   0x0800FFB8  sub_0800FFEC  return p + (*p + 4);
//   0x0800FFC0  sub_0800FFF4  memcpy_(arg0, arg1 + 0x24, 6);
//   0x0800FFD4  sub_08010008  追加字节（上限 29）
//   0x0800FFF4  sub_08010028  memcpy_(arg0 + 0x24, arg1, 6);
//   0x08010004  sub_08010038  清空记录
//
// 移植只做了：#include "common.h" -> "prelude.h"、s32/s16/s8 -> i32/i16/i8、
// 合并时去重了 memcpy 与函数前置声明。未改任何逻辑/常量。
//
// 验证：
//   python Tools/verify.py func 0x0800FF6C 0xC0 Tools/p19d8/final/more_items_0800FF6C.c
//   -> MATCH 192 bytes (2 relocs)

#include "prelude.h"
void memcpy_(void *, void *, i32) asm("memcpy");

/* ---- sub_0800FFA0 ---- */

void RotateWordsLeftAndInsert(i32,i32,i32,i32,i32,i32);
i32 sub_0800FD34(i32 a,i32 b,i32 c,i32 d);
void __12RucksackItem(i32 *);
u8 sub_0800F080(i32 *);
void __7ArticleUi(u8 *,i32);
void __12RucksackItemG7Article(i32 *,u8);
i32 *sub_0800FCF8(i32 *a,i32 b,i32 c);
i32 sub_0800FDD8(i32 *a,i32 b,i32 c);
typedef struct {u16 a:10,b:6,c:10,d:6,e:10;} Bits;
typedef struct {i32 x;u8 pad[32];Bits bits;} Obj;
Obj *sub_0800FFA0(Obj *a){Bits *p; a->x=0;p=&a->bits;{u32 v=0x234;p->a=v;}p->b=0;p->c=0;p->d=0;p->e=0;return a;}

/* ---- sub_0800FFE4 ---- */

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 sub_0800FFE4(i32 *arg0) {
    return *arg0;
}

/* ---- sub_0800FFE8 ---- */

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 sub_0800FFE8(i32 arg0) {
    return arg0 + 4;
}

/* ---- sub_0800FFEC ---- */

void *sub_0800FFEC(u8 *p) {return p+(*(u32 *)p+4);}

/* ---- sub_0800FFF4 ---- */

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif


i32 sub_0800FFF4(i32 arg0, i32 arg1) {
    memcpy_((void *)arg0, (void *)(arg1 + 0x24), 6);
    return arg0;
}

/* ---- sub_08010008 ---- */

void *sub_0800FFEC(u8 *p);
void sub_08010008(u8 *p,u32 c) {if(*(u32 *)p<=29){u8 *q=p+(*(u32 *)p+4); if(q)*q=c; ++*(u32 *)p;}}

/* ---- sub_08010028 ---- */

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif


void sub_08010028(i32 arg0, M2C_UNK arg1) {
    memcpy_((void *)(arg0 + 0x24), (void *)arg1, 6);
}

/* ---- sub_08010038 ---- */

void sub_08010038(u8 *p)
{
  u8 *first;
  u8 *last;
  u8 *end;
  u8 *i;
  u32 n;
  u32 z;
  first = p + 4;
  last = p + ((*((volatile u32 *) p)) + 4);
  z = 0;
  end = last;
  i = first;
  do { n = *((u32 *) p); } while (0);
  if (i != end)
  {
    do
    {
      ++i;
    }
    while (i != end);
  }
 do { i = first; } while (0);
  end = last;
  *((u32 *) p) = n - (end - i) + z;
}
