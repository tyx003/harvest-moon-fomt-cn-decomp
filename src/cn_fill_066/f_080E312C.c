#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080CFF54(void);
i32 func_080CFF38(void);
i32 func_080CFEC8(i32,u8);
i32 func_080CFDDC(i32,i32,i32,i32);
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef u32 (*Method)(void *);
#define V(p,o) (F(F(p,u8 *,0),Method,o)(p))
i32 func_080E312C(void *p) {
i32 r; u32 bits,mask;
if(F(p,u8,0x1B8)) {
bits=V(p,0x108)>>8; mask=1; mask &= bits;
if(mask) goto no;
bits=V(p,0x108)>>8; mask=2; mask &= bits;
if(mask) goto no;
}
r=func_080CFF54();
if(r!=11) { no: return 0; }
return 1;
}
u32 func_080E3184(void *p);
void func_080E31F4(void *p,i32 a,u8 b);
void func_080E3204(void *p,i32 a,i32 b,i32 c,i32 d);
