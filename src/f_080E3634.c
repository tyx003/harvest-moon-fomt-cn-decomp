#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809E31C(void *a,i32 b);
void *func_080E3634(u8 *start,u8 *end,i32 key) {
u8 *limit=end; i32 value=key; u8 *cur=start;
i32 n=((i32)limit-(i32)cur)>>5;
if(n>0) do {
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
n--;
}while(n>0);
if((((i32)limit-(i32)cur)>>3)==1) goto one;
if((((i32)limit-(i32)cur)>>3)<=1) return limit;
if((((i32)limit-(i32)cur)>>3)==2) goto two;
if((((i32)limit-(i32)cur)>>3)!=3) return limit;
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
two:
if((u8)func_0809E31C(cur,value))return cur;cur+=8;
one:
if(!(u8)func_0809E31C(cur,value)) return limit;
return cur;
}
