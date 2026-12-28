#include "prelude.h"
#define FieldObjectRuntime_GetSpriteArchiveFC4 func_0801F97C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080AC71C(void *);
void func_0803AE3C(void *, i32);
i32 func_0801FA48(u8 *p, i32 i);
static inline void destroy(void *p){if(p)func_0803AE3C(p,3);}
void func_0801FA0C(u8 *p);
u32 func_0801F982(u32 x);
u8 *FieldObjectRuntime_GetSpriteArchiveFC4(u8 *p){return p+0xfc4;}
