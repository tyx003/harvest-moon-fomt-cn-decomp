#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08051AC0(u8 *base,i32 x,i32 y,i32 t){i32 a,i,row,b;i16 *p1,*p2;a=t*4+0x20C0;i=0;row=y<<6;b=t*4+0x20C2;x<<=1;row+=0xF8;p1=(i16*)((x+row)+(u32)base);y<<=6;y+=0xB8;x+=y;p2=(i16*)(x+(u32)base);do{*p2=a+i;*p1=b;b++;p1++;p2++;i++;}while(i<=1);}
