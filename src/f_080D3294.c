#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *func_080D32E0(u8 *,u8 *);
u8 *func_080D3294(u8 *p,u8 *dest) {
 u8 *start=p;
 if(!((u32)(p=start)&3)) {
 while(!(((*(u32 *)p+0xfefefeff)&~*(u32 *)p)&0x80808080))p+=4;
 }
 while(*p)p++;
 func_080D32E0(p,dest);
 return start;
}
