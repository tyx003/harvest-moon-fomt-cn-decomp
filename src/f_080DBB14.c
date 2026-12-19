#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D7754(void*,i32,i32,i32,i32,i32);void func_080DBB14(u8 *o,i32 a,i32 b,i32 c,i32 d){void **p;p=*(void ***)(o+168);func_080D7754(o,a,((i32 (*)(void*))(*(void **)((u8*)*p+20)))(p),b,c,d);}
