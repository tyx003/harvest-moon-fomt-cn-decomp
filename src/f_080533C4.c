/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 SceneContext_GetInput(void*); i32 SceneContext_GetResourceQueue(void*); i32 SceneContext_GetDisplayRegs(void*); i32 SceneContext_GetTaskQueue(void*); i32 SceneContext_GetEvents(void*);
i32 func_08050AC8(i32,i32,i32,i32,i32,i32,void*);
void func_08050AE8(i32); void func_08050B00(i32); i32 func_08050B7C(i32);
void func_08050B18(i32,void*); void func_08050B2C(i32,void*,void*); void func_08050BBC(i32,void*,void*,void*,i32,i32,i32);
extern u8 D_080F9BD4[],D_080F9BF0[],D_080F9BF8[],D_080F9C00[],D_080F9C84[],D_080F9CCC[],D_080F9D48[],D_080F9E48[],D_080F9E8C[],D_080F9EA8[],D_080F9EC4[],D_080F9EDC[],D_080F9EF4[],D_080F9F24[],D_080F9F34[];
#define H(off) (*(i16*)(p+(off)))
#define W(off) (*(i32*)(p+(off)))
void func_080533C4(u8 *p) {
i32 obj,a,b,c,d,e,result; i16 zero;
u8 *arg;
obj=W(16); a=SceneContext_GetInput(p); b=SceneContext_GetResourceQueue(p); c=SceneContext_GetDisplayRegs(p); d=SceneContext_GetTaskQueue(p); e=SceneContext_GetEvents(p); arg=p+20;
switch(func_08050AC8(obj,a,b,c,d,e,arg)) {
case 0:
if(H(0x232C)==0) {func_08050AE8(W(16)); H(0x232C)=3;} else H(0x232C)=2;
break;
case 3:
if(H(0x232C)==5) {func_08050B00(W(16)); H(0x232C)=1;}
else if(H(0x232C)==4) {
result=func_08050B7C(W(16)); zero=0; H(0x232C)=3;
switch(H(0x2328)) {
case 2: if(result==1) {H(0x232E)=zero;H(0x2328)=3;} else if(result==2) {H(0x232E)=1;H(0x232C)=5;} break;
case 9:
if(result==1) H(0x232E)=zero; else if(result==2) H(0x232E)=1;
H(0x232C)=5; break;
case 23:
if(result==1) H(0x232E)=zero; else if(result==2) H(0x232E)=1;
H(0x232C)=5; break;
}
} else if(H(0x232C)==3) {
H(0x232C)=5;
switch(H(0x2328)) {
case 2: func_08050BBC(W(16),D_080F9BD4,D_080F9BF0,D_080F9BF8,0,0,0);H(0x232C)=4;break;
case 3:func_08050B18(W(16),D_080F9C00);break;
case 5:func_08050B18(W(16),D_080F9C84);break;
case 6:func_08050B18(W(16),D_080F9CCC);break;
case 7:func_08050B18(W(16),D_080F9D48);H(0x2328)=9;H(0x232C)=3;break;
case 8:func_08050B18(W(16),D_080F9E48);H(0x2328)=9;H(0x232C)=3;break;
case 9:func_08050BBC(W(16),D_080F9E8C,D_080F9BF8,D_080F9BF0,0,0,0);H(0x232C)=4;break;
case 24:func_08050B18(W(16),D_080F9EA8);break;
case 25:func_08050B18(W(16),D_080F9EC4);break;
case 23:func_08050BBC(W(16),D_080F9EDC,D_080F9BF0,D_080F9BF8,0,0,0);H(0x232C)=4;break;
case 26:func_08050B18(W(16),D_080F9EF4);break;
case 20:func_08050B2C(W(16),D_080F9F24,p+0x23A0);break;
case 21:func_08050B18(W(16),D_080F9F34);break;
}
}
break;
case 1:case 2:case 4:case 5:case 6:break;
}
}
