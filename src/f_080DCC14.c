#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D099C(void); i32 func_080AB1C0(i32); void func_0803A0E4(void*,i32); u8 func_0805E634(i32);
void func_080DCC14(u8 *p) {
i8 *state; i32 v; i32 val;
state=(i8*)(p+0x62);
switch(*state) {
case 0:
if ((func_080D099C()>>4)&3) func_0803A0E4(p,207);
v=(func_080AB1C0(2)+6)*60;
*(u16*)(p+0x60)=v;
*state=1; break;
case 1:
val=*(u16*)(p+0x60)-1;
*(u16*)(p+0x60)=val;
if((i16)val<0) *state=0;
break;
}
if(p[0x47]==0) {
v=func_0805E634((i32)(p+0x30));
if((i32)((u32)v<<30)<0) p[0x44]=1;
} else p[0x47]=0;
}
