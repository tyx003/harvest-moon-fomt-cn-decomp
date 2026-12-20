#include "prelude.h"
/* ABI: func_0809AB4C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809AB4C();
#undef EC
void *func_0802363C(void *object, i32 arg, i32 position);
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
void func_08023688(void *p,i32 flags);
void *func_0802363C(void *p,i32 a,i32 b){
i32 pos[2];
func_0809AB4C(pos,(void *)b);
func_0801FDCC(p,a,pos,0x921);
*(i32 *)((u8 *)p+20)=0x080E56C4;
*(i32 *)((u8 *)p+52)=b;
func_08023D44(p,func_08023DB4(p),*((u8 *)p+32));
return p;
}
i32 func_08023598(u32 x);
i32 func_08023584(u32 x);
