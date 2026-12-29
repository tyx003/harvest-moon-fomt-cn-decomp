#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct GridCell { u8 kind:4; u16 value:6; u16 rest:6; } __attribute__((packed));
u32 func_0809D30C(u8 *p,i32 x,i32 y){i32 offset=x*2; offset+=y*56; return ((struct GridCell *)(p+offset+4))->kind;}
i32 func_0809D438(i32,u32,i32);
i32 func_0809D3EC(u8 *p,i32 x,i32 y,i32 a);
u32 func_0809D1D4(void *unused,u32 n);
i32 func_0809CE50(void *unused,u32 n);
