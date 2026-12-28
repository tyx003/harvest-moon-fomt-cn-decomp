#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_08022750 (matched), with its names changed by decomp.wtf */

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
extern i32 func_0809B7F8(i32);
extern i32 func_0809B6E4(i32);
extern u16 D_080F02C8[];
i32 func_08022738(void *p,i32 arg1);
i32 func_08023314(void *p) { return func_0809B7F8(F(p,i32,0x34)); }
u16 func_08022714(void *p,i32 i);
i32 func_080226E4(void *p);
