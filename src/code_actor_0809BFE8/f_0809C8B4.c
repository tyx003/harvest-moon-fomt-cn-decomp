#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809C85C(u8 *p,i32 i);
i32 func_0809C868(void *p,i32 i);
extern i32 D_08103A70[];
i32 func_0809C8B4(void *p,i32 i){return D_08103A70[i];}
void *func_0809C7B0(void *p);
