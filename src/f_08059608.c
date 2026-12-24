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

void *SceneContext_GetInput(void*);
void *SceneContext_GetResourceQueue(void*);
void *SceneContext_GetDisplayRegs(void*);
void *SceneContext_GetTaskQueue(void*);
void *SceneContext_GetEvents(void*);
u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050AE8(void*);
void func_08050B00(void*);
i32 func_08050B7C(void*);
void func_08050BBC(void*,void*,void*,void*,i32,i32,void*);
void func_08050B2C(void*,void*,void*);
extern u8 D_080FA280[],D_080FA294[],D_080FA29C[],D_080FA2A4[],D_080FA2B4[],D_080FA2D0[],D_080FA2E4[],D_080FA30C[],D_080FA330[],D_080FA344[],D_080FA360[],D_080FA418[],D_080FA454[],D_080FA490[],D_080FA4FC[],D_080FA578[],D_080FA588[],D_080FA594[],D_080FA5A8[],D_080FA5C0[],D_080FA608[],D_080FA658[],D_080FA688[];
#define MB(menu,o) (*(u8*)((menu)+(o)))
#define MH(menu,o) (*(i16*)((menu)+(o)))
#define MU(menu,o) (*(u16*)((menu)+(o)))
#define MP(menu,o) (*(void**)((menu)+(o)))
static inline void openChoiceDialog(void*controller,void*world,void*menuState,void*inputState,void*selection){func_08050BBC(controller,world,menuState,inputState,0,0,selection);}
void func_08059608(u8 *menu){
 void *controller,*world,*menuState,*inputState,*viewState,*clockState,*selection; i32 state,choice,zeroValue,three;
 controller=MP(menu,16);world=SceneContext_GetInput(menu);menuState=SceneContext_GetResourceQueue(menu);inputState=SceneContext_GetDisplayRegs(menu);viewState=SceneContext_GetTaskQueue(menu);clockState=SceneContext_GetEvents(menu);selection=menu+20;
 switch(func_08050AC8(controller,world,menuState,inputState,viewState,clockState,selection)){
 case 0:
 if(MB(menu,0x1109)==0){func_08050AE8(MP(menu,16));MB(menu,0x1109)=3;}else MB(menu,0x1109)=2;
 break;
 case 3:
 state=MB(menu,0x1109);
 if(state==5){func_08050B00(MP(menu,16));MB(menu,0x1109)=1;}
 else if(state==4){
 choice=func_08050B7C(MP(menu,16));zeroValue=0;three=3;
 MB(menu,0x1109)=three;
 switch(MH(menu,0x1104)){
 case 2:if(choice==1){MB(menu,0x110a)=zeroValue;MH(menu,0x1104)=three;}else if(choice==2){MB(menu,0x110a)=1;MH(menu,0x1104)=state;}break;
 case 7:if(choice==1){MB(menu,0x110a)=zeroValue;MH(menu,0x1104)=8;}else if(choice==2){MB(menu,0x110a)=1;MH(menu,0x1104)=9;}break;
 case 14:if(choice==1)MH(menu,0x1104)=15;else if(choice==2)MH(menu,0x1104)=21;break;
 case 20:if(choice==1)MH(menu,0x1104)=21;else if(choice==2)MH(menu,0x1104)=15;break;
 }
 }else if(state==3){
 MB(menu,0x1109)=5;
 switch((i16)(MH(menu,0x1104)-2)){
 case 0:openChoiceDialog(MP(menu,16),D_080FA280,D_080FA294,D_080FA29C,menu+0x11c0);MB(menu,0x1109)=4;break;
 case 1:func_08050B2C(MP(menu,16),D_080FA2A4,menu+0x11c0);break;
 case 2:func_08050B2C(MP(menu,16),D_080FA2B4,menu+0x11c0);break;
 case 5:openChoiceDialog(MP(menu,16),D_080FA2D0,D_080FA294,D_080FA29C,menu+0x11c0);MB(menu,0x1109)=4;break;
 case 6:if(MB(menu,0x10ee)==0)func_08050B2C(MP(menu,16),D_080FA2E4,menu+0x11c0);else func_08050B2C(MP(menu,16),D_080FA30C,menu+0x11c0);break;
 case 7:func_08050B2C(MP(menu,16),D_080FA330,menu+0x11c0);break;
 case 12:openChoiceDialog(MP(menu,16),D_080FA344,D_080FA294,D_080FA29C,menu+0x11c0);MB(menu,0x1109)=4;break;
 case 13:func_08050B2C(MP(menu,16),D_080FA360,menu+0x11c0);MH(menu,0x1104)=16;MB(menu,0x1109)=3;break;
 case 14:func_08050B2C(MP(menu,16),D_080FA418,menu+0x11c0);MH(menu,0x1104)=17;MB(menu,0x1109)=3;break;
 case 15:func_08050B2C(MP(menu,16),D_080FA454,menu+0x11c0);MU(menu,0x117e)=120;MH(menu,0x1104)=18;MB(menu,0x1109)=3;break;
 case 16:func_08050B2C(MP(menu,16),D_080FA490,menu+0x11c0);MU(menu,0x117e)=60;MH(menu,0x1104)=19;MB(menu,0x1109)=3;break;
 case 17:func_08050B2C(MP(menu,16),D_080FA4FC,menu+0x11c0);MU(menu,0x117e)=255;MH(menu,0x1104)=20;MB(menu,0x1109)=3;break;
 case 18:openChoiceDialog(MP(menu,16),D_080FA578,D_080FA588,D_080FA594,menu+0x11c0);MB(menu,0x1109)=4;break;
 case 19:func_08050B2C(MP(menu,16),D_080FA5A8,menu+0x11c0);break;
 case 20:func_08050B2C(MP(menu,16),D_080FA5C0,menu+0x11c0);break;
 case 24:func_08050B2C(MP(menu,16),D_080FA608,menu+0x11c0);break;
 case 28:func_08050B2C(MP(menu,16),D_080FA658,menu+0x11c0);break;
 case 31:func_08050B2C(MP(menu,16),D_080FA688,menu+0x11c0);break;
 }
 }
 break;
 case 1:case 2:case 4:case 5:case 6:break;
 }
}
