#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D3100(const void *a,const void *b,u32 n) {
 const u8 *p=a,*q=b;
 const u32 *w,*v;
 if(n>3 && !(((u32)p|(u32)q)&3)) {
 w=(const u32*)p;v=(const u32*)q;
 while(n>3) {
 if(*w!=*v) break;
 w++;v++;n-=4;
 }
 p=(const u8*)w;q=(const u8*)v;
 }
 for(;;) {
 u32 old=n;n--;
 if(!old)break;
 {i32 x=*p,y=*q;if(x!=y){n=x;return n-y;}}
 p++;q++;
 }
 return 0;
}
