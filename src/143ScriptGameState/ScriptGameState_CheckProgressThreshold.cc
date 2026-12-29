#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
i32 func_0809C0CC(void *,u16);
u32 func_0809DED4(void *);
u32 func_0809DEE4(void *);
void *func_080A02B0(void *,i32);
i32 func_0804524C(void *arg0,u16 arg1,i32 arg2,u32 arg3,bool arg4) {
u32 v; void *q;
u8 f=arg4;
u8 **p=(u8 **)((u8 *)arg0+0x350);
if ((u8)func_0809C0CC(*p+0x214C,arg1)) return 1;
q=func_080A02B0(*p+0x1CD4,arg2);
if(q) {
if(f==0) v=func_0809DED4(q); else v=func_0809DEE4(q);
if(v>=arg3) goto success;
}
return 0;
success:return 2;
}
}
