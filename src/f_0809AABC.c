#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809AABC(void *a) { u32 *p=(void *)((u8 *)a+8); u32 *q; u32 v; p=(void *)((u8 *)p+((*p-1)*8+4)); q=(void *)((u8 *)a+0x124); a=(void *)*q; {u32 b=p[1]; p++; if((u32)a>=b)p=q;} return *p;}
