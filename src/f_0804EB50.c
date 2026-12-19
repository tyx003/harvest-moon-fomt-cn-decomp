#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0692(i32,i32);
void func_0804EB50(i32 arg0,i16 *arg1,u32 arg2,i32 pal,i32 stride) {
i16 *r; i16 *p; i32 q; i32 t; i32 n; u32 flags; u32 base;
n=arg0; base=(u16)arg2; pal <<=16; p=arg1; flags=(u32)pal>>4;
do { q=func_080D0692(n,10); t=base+(n-q*10)*4;
*p=(t+1)|flags; p[-1]=flags|t; r=(i16 *)((stride*2)+(u32)p); *r=(t+3)|flags; r[-1]=(t+2)|flags; n=q; p-=2;
} while(n);
}
