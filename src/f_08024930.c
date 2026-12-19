#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080005D4(i32);
i32 func_0802AFF4(i32,void*);
i32 func_0809C0CC(void*,i32);
i32 func_080D30C8(void*,i32);
typedef union {struct {i16 a,b,c,d;} h; i32 w[2];} Rect24;
void func_080321A0(Rect24*,void*);
i32 func_08024930(u8 *p){
 i8 state=2; u8 *q;
 if(*(u16*)(p+4)==19) {
 q=*(u8**)(p+52);
 if(((u32)(q[0x2171]<<27)>>30)==1 || (u8)func_0809C0CC(q+0x214c,74)) state=1;
 }
 p[33]=state;
 func_0802AFF4(func_080005D4(644),p);
}
Rect24 *func_08024990(Rect24 *out,u8*p);
void func_08024A08(u8*p);
void func_08024A1C(u8*p);
