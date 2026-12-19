#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0804DFA4 (matched), with its names changed by decomp.wtf */
i32 func_0800F170(i32);i32 func_0800B8F0(i32,i32);i32 func_0800C040(i32);i32 func_0800F75C(i32);
i32 func_0804DFFC(void*p,i32 a){i32 t; if((u8)func_0800F170(*(i32*)((u8*)p+0x350)+0x1c2c)||func_0800F75C(*(i32*)((u8*)p+0x350)+0x1c38)||((t=func_0800C040(*(i32*)((u8*)p+0x350)+0x1f4))&&func_0800B8F0(t,a)))return 1;return 0;}
void func_080D3510(u32*,void*,u32);
void func_0804E5C8(u32 size,void*dest,u32 color);
i32 func_0804EEEC(u8*p);
i32 func_0804EF04(u8*p);
