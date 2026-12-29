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

void *SceneContext_GetInput(void*); void *SceneContext_GetResourceQueue(void*); void *SceneContext_GetDisplayRegs(void*); void *SceneContext_GetTaskQueue(void*); void *SceneContext_GetEvents(void*);
i32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050C00(void*); void func_08050AE8(void*); void func_08050B00(void*);
void func_08050BF4(void*,void*); void func_08050B2C(void*,void*,void*);
extern u8 D_080FAABC[];
extern u8 D_080FAAC0[];
extern u8 D_080FAB08[];
extern u8 D_080FAB0C[];
extern u8 D_080FAB5C[];
extern u8 D_080FAB94[];
extern u8 D_080FABA4[];
extern u8 D_080FABB0[];
extern u8 D_080FAC58[];
extern u8 D_080FAC90[];
extern u8 D_080FACF8[];
extern u8 D_080FAD50[];
extern u8 D_080FAD6C[];
extern u8 D_080FADB4[];
extern u8 D_080FADF0[];
extern u8 D_080FADF8[];
extern u8 D_080FB580[];
extern u8 D_080FAE1C[];
extern u8 D_080FAE24[];
extern u8 D_080FAE58[];
extern u8 D_080FAEAC[];
extern u8 D_080FAF28[];
extern u8 D_080FAFBC[];
extern u8 D_080FAFF4[];
extern u8 D_080FB034[];
extern u8 D_080FB054[];
extern u8 D_080FB0B0[];
extern u8 D_080FB0F4[];
void func_0805F338(u8 *p) {
void *a,*b,*c,*d,*e,*f,*g;
a=*(void**)(p+16); b=SceneContext_GetInput(p); c=SceneContext_GetResourceQueue(p); d=SceneContext_GetDisplayRegs(p); e=SceneContext_GetTaskQueue(p); f=SceneContext_GetEvents(p);g=p+20;
switch(func_08050AC8(a,b,c,d,e,f,g)) {
case 0: {i16 *s=(i16*)(p+0x6426); if(*s==0){func_08050C00(*(void**)(p+16));func_08050AE8(*(void**)(p+16));*s=3;}else if(*s==6){*s=0;}else{*s=2;} break;}
case 1: case 2: case 4: case 5: case 6: break;
case 3: {i16 *s=(i16*)(p+0x6426); if(*s==5){func_08050B00(*(void**)(p+16));*s=1;}else if(*s==6){func_08050B00(*(void**)(p+16));}else if(*s==3){*s=5; switch(*(i16*)(p+0x6424)){case 0: func_08050BF4(*(void**)(p+16),D_080FAABC); func_08050B2C(*(void**)(p+16),D_080FAAC0,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=1;break;
case 1: func_08050BF4(*(void**)(p+16),D_080FAB08); func_08050B2C(*(void**)(p+16),D_080FAB0C,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=2;break;
case 2: func_08050BF4(*(void**)(p+16),D_080FAABC); func_08050B2C(*(void**)(p+16),D_080FAB5C,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=3;break;
case 3: func_08050BF4(*(void**)(p+16),D_080FAB08); func_08050B2C(*(void**)(p+16),D_080FAB94,p+0x6428);break;
case 4: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FABB0,p+0x6428);break;
case 5: func_08050BF4(*(void**)(p+16),D_080FAABC); func_08050B2C(*(void**)(p+16),D_080FAC58,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=6;break;
case 6: func_08050BF4(*(void**)(p+16),D_080FAB08); func_08050B2C(*(void**)(p+16),D_080FAC90,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=7;break;
case 7: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FACF8,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=9;break;
case 9: func_08050BF4(*(void**)(p+16),D_080FAB08); func_08050B2C(*(void**)(p+16),D_080FAD50,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=10;break;
case 10: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FAD6C,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=11;break;
case 11: func_08050BF4(*(void**)(p+16),D_080FAABC); func_08050B2C(*(void**)(p+16),D_080FADB4,p+0x6428);break;
case 14: func_08050BF4(*(void**)(p+16),D_080FADF0); func_08050B2C(*(void**)(p+16),D_080FADF8,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=15;break;
case 15:  func_08050B2C(*(void**)(p+16),(u8*)0x080FAE14,p+0x6428);break;
case 16: func_08050BF4(*(void**)(p+16),D_080FAE1C); func_08050B2C(*(void**)(p+16),D_080FAE24,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=17;break;
case 17: func_08050BF4(*(void**)(p+16),D_080FAE1C); func_08050B2C(*(void**)(p+16),D_080FAE58,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=18;break;
case 18: func_08050BF4(*(void**)(p+16),D_080FAE1C); func_08050B2C(*(void**)(p+16),D_080FAEAC,p+0x6428);break;
case 19: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FAF28,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=20;break;
case 20: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FAFBC,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=21;break;
case 21: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FAFF4,p+0x6428);break;
case 22: func_08050BF4(*(void**)(p+16),D_080FAE1C); func_08050B2C(*(void**)(p+16),D_080FB034,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=23;break;
case 23: func_08050BF4(*(void**)(p+16),D_080FAE1C); func_08050B2C(*(void**)(p+16),D_080FB054,p+0x6428);*(i16*)(p+0x6426)=6;*(i16*)(p+0x6424)=24;break;
case 24: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FB0B0,p+0x6428);break;
case 25: func_08050BF4(*(void**)(p+16),D_080FABA4); func_08050B2C(*(void**)(p+16),D_080FB0F4,p+0x6428);break;
}}break;}}}
