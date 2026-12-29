/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 SceneContext_InputGetHeldKeys(i32);
u32 func_080D30C8(void *, u32);
i32 func_080CFF54(void);
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef u32 (*Method)(void *);
#define V(p,o) (F(F(p,u8 *,0),Method,o)(p))
i32 func_080E2FF4(i32 p);
i32 func_080E300C(void *p);
u8 func_080E3078(void *p);
i32 func_080E30D0(void *p) {
i32 r; u32 bits, mask;
if(F(p,u8,0x1B8)) {
bits=V(p,0x104)>>8; mask=1; mask &= bits;
if(mask) goto no;
bits=V(p,0x104)>>8; mask=2; mask &= bits;
if(mask) goto yes;
}
r=func_080CFF54();
if(r==0 || r==11) { no: return 0; }
yes: return 1;
}
