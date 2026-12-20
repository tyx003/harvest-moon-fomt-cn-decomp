#include "prelude.h"
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
void func_08023688(void *object, i32 flags);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
i32 func_0809AB5C(i32,i32 *);
i32 func_080D30CC(void *,i32,i32);
i32 func_0801FDCC(void *,i32,i32 *,i32);
i32 func_08023D44(void *,i32,u8);
i32 func_08023DB4(void *);
void func_08023688(void *p,i32 flags){
i32 pos[2];i32 state;void *q;
*(i32 *)((u8 *)p+20)=0x080E56C4;
state=*(i32 *)((u8 *)p+52);
func_08031F04(pos,p);func_0809AB5C(state,pos);
*(i32 *)((u8 *)p+20)=0x080E5690;
q=*(void **)((u8 *)p+16);
if(q)func_080D30CC(q,3,*(i32 *)((u8 *)*(void **)((u8 *)q+4)+8));
if(1&flags)func_08000608(p);
}
void *func_0802363C(void *p,i32 a,i32 b);
i32 func_08023598(u32 x);
i32 func_08023584(u32 x);
