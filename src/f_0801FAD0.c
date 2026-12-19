#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_080A54D4(i32);
extern u8 D_080E629C[];
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0801FAD0(void *p) { return func_080A54D4(F(p,i32,4)); }
void func_0801FAA0(void *p, i32 i);
void func_0801FB0C(void *p,i32 v,void *data);
void *func_0801FA88(void *p,i32 i);
