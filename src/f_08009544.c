#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080094B4 (matched), with its names changed by decomp.wtf */
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
extern i32 func_08000528(i32);
extern void func_080004F4(void);
extern void func_08009948(i32,i32);
extern void func_0800998C(i32);
extern void func_080D2F08(void *,void *,i32);
extern i32 func_0800934C(i32);
void func_080095C8(i32 a,i32 b);
void func_08009574(i32 a);
void *func_080096B8(void *p);
i32 func_08009544(i32 a) { return func_0800934C(a+12); }
