#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080CFF38(void);
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef u32 (*Method)(void *);
#define V(p,o) (F(F(p,u8 *,0),Method,o)(p))
u32 func_080E3184(void *p) {
u32 bits,mask;
i32 r;
if(F(p,u8,0x1B8)) {
bits=V(p,0x108)>>8; mask=1; mask &= bits;
if(mask) goto yes;
bits=V(p,0x108)>>8; mask=2; mask &= bits;
if(mask) { yes: return 1; }
}
r=func_080CFF38();
return (u32)((0-r)|r)>>31;
}
