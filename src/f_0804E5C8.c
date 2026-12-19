#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 IsRecordEmpty(i32);i32 func_0800B300(i32,i32);i32 func_0800BCBC(i32);i32 func_0800F3F0(i32);
i32 func_0804DFA4(void*p,i32 a);
void func_080D2F04(u32*,void*,u32);
void func_0804E5C8(u32 size,void*dest,u32 color){u32 fill;u32 c=15&color;c|=c<<4;c|=c<<8;c|=c<<16;color=(u16)size*((size>>16)<<5);fill=c;func_080D2F04(&fill,dest,((color>>2)&0x1fffff)|0x1000000);}
i32 func_0804EEEC(u8*p);
static inline i32 has(u8*p){i32 r=0;if(p[4])r=1;return r;}
i32 func_0804EF04(u8*p);
