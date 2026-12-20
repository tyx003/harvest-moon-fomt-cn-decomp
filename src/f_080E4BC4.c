#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E79AC[];
extern u8 D_080E79B8[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000528(i32); i32 func_0800050C(i32); i32 func_080D07C4(i32,void *); void func_080E4BB0(void);
static inline u32 maskInterrupts(u16 mask) { return mask & func_08000528(mask); }
void *func_080E4BC4(void *p,i32 *a) {
 void *prev;
 ((u32 *)p)[5]=(u32)D_080E79AC; *(i32 *)p=*a;
 *(u16 *)((u8 *)p+4)=maskInterrupts(4);
 prev=*(void **)(MEM_IWRAM + 0x414); *(void **)(MEM_IWRAM + 0x414)=p; ((void **)p)[2]=prev;
 ((u32 *)p)[3]=(u32)D_080E79B8; ((i32 *)p)[4]=func_080D07C4(2,(void*)0x080E4BB1);
 func_0800050C(4); return p; }
