#define FarmTaskTarget_ResolvePosition func_080335C4
#define FarmTaskTarget_ReadEntityPosition func_08033594
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0800C6D0(void*,u8*,u32);
u16 *GetContainerSlotPosition(u16*,void*,u32);
void method_0800D0C0__C4BarnUi(i16*,void*,i32);
void *FarmTaskTarget_ReadEntityPosition(void*,void*,i32);
void *FarmTaskTarget_ResolvePosition(void *out,u8 *in,u8 *a,void *b) {
switch ((u32)(in[0]<<28)>>28) {
default: case 0: ((u16*)out)[0]=0; ((u16*)out)[1]=0; break;
case 1: case 2: {u32 x=in[1];u32 y=in[2];i32 vx=x*16+280;i32 vy=y*16+184;((u16*)out)[0]=vx;((u16*)out)[1]=vy;break;}
case 3: func_0800C6D0(out,a+1020,in[1]);break;
case 4: GetContainerSlotPosition(out,a+1500,in[1]);break;
case 5: method_0800D0C0__C4BarnUi(out,a+1500,in[1]);break;
case 6: FarmTaskTarget_ReadEntityPosition(out,b,in[1]+54);break;
case 7: FarmTaskTarget_ReadEntityPosition(out,b,in[1]+46);break;
case 8: FarmTaskTarget_ReadEntityPosition(out,b,in[1]+76);break;
}return out;
}
