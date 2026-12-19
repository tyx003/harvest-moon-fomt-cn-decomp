#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D98(void *, i32);
i32 func_08000360(i32);
i32 func_080789C8(i32,i32,i32);
u32 *func_080E2B38(u32 *,u32 *,u32 *,i32,i32);
i32 func_0809AC60(i32);
u32 func_080D092E(i32,i32);
void func_0807AD18(void *p,i32 a);
void *func_0807ABDC(void *p,i32 *q,i32 a,i32 b);
i32 func_0807AB98(void *p) {
u32 key; u32 **range=(u32 **)((u8 *)p+0xA60);
u32 *begin=range[0], *end=range[1], *found; i32 result;
key=*(u16 *)((u8 *)p+0x840)>>4;
found=func_080E2B38(begin,end,&key,0,0);
result=0; if(found!=end && key>=*found) result=1; return result;
}
u32 func_0807B498(i32 unused,i32 a);
