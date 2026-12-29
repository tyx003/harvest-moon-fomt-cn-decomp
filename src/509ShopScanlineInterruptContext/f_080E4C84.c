#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E79C4[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
i32 func_08000528(i32);
i32 func_0800050C(i32);
i32 func_080D07C4(i32, void *);
void func_080E4BB0(void);
void func_080E4C84(void *p, i32 flags) {
 ((u32 *)p)[1]=(i32)(D_080E79C4);
 *(u32 *)(MEM_IWRAM + 0x414)=*(u32 *)p;
 if(flags & 1) func_08000608(p);
}
void *func_080E4BC4(void *p, i32 *a);
i32 sub_080E5DDA(i32 a,u32 b);
void sub_080E5DEA(u32 a);
