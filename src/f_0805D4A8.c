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
extern u8 D_080FA9A0[],D_080FA9B8[],D_080FA9C0[],D_080FA9C8[],D_080FA9D8[],D_080FA9F4[],D_080FAA04[],D_080FAA18[];
#define MENU_HALF(menu,o) (*(i16*)((menu)+(o)))
#define MENU_PTR(menu,o) (*(void**)((menu)+(o)))
static inline void openChoiceDialog(void*controller,void*world,void*menuState,void*inputState,void*selection){func_08050BBC(controller,world,menuState,inputState,0,0,selection);}
/* Updates a choice dialog and opens the text for the selected branch. */
void func_0805D4A8(u8 *menu){
 void *controller,*world,*menuState,*inputState,*viewState,*clockState,*selection; i32 state,choice,zeroValue;
 controller=MENU_PTR(menu,16);world=SceneContext_GetInput(menu);menuState=SceneContext_GetResourceQueue(menu);inputState=SceneContext_GetDisplayRegs(menu);viewState=SceneContext_GetTaskQueue(menu);clockState=SceneContext_GetEvents(menu);selection=menu+20;
 switch(func_08050AC8(controller,world,menuState,inputState,viewState,clockState,selection)){
 case 0:
 if(MENU_HALF(menu,2780)==0){func_08050AE8(MENU_PTR(menu,16));MENU_HALF(menu,2780)=3;}else MENU_HALF(menu,2780)=2;
 break;
 case 3:
 state=MENU_HALF(menu,2780);
 if(state==5){func_08050B00(MENU_PTR(menu,16));MENU_HALF(menu,2780)=1;}
 else if(state==4){
 choice=func_08050B7C(MENU_PTR(menu,16));zeroValue=0;
 MENU_HALF(menu,2780)=3;
 switch(MENU_HALF(menu,2778)){
 case 2:if(choice==1){MENU_HALF(menu,2782)=zeroValue;MENU_HALF(menu,2778)=3;}else if(choice==2){MENU_HALF(menu,2782)=1;MENU_HALF(menu,2778)=state;}break;
 case 8:if(choice==1){MENU_HALF(menu,2782)=zeroValue;MENU_HALF(menu,2780)=5;MENU_HALF(menu,2778)=9;}else if(choice==2){MENU_HALF(menu,2782)=1;MENU_HALF(menu,2778)=10;}break;
 }
 }else if(state==3){
 MENU_HALF(menu,2780)=5;
 switch((i16)(MENU_HALF(menu,2778)-2)){
 case 0:openChoiceDialog(MENU_PTR(menu,16),D_080FA9A0,D_080FA9B8,D_080FA9C0,menu+2796);MENU_HALF(menu,2780)=4;break;
 case 1:func_08050B2C(MENU_PTR(menu,16),D_080FA9C8,menu+2796);break;
 case 2:func_08050B2C(MENU_PTR(menu,16),D_080FA9D8,menu+2796);break;
 case 6:openChoiceDialog(MENU_PTR(menu,16),D_080FA9F4,D_080FA9B8,D_080FA9C0,menu+2796);MENU_HALF(menu,2780)=4;break;
 case 8:func_08050B2C(MENU_PTR(menu,16),D_080FAA04,menu+2796);break;
 case 5:func_08050B2C(MENU_PTR(menu,16),D_080FAA18,menu+2796);break;

 }
 }
 break;
 case 1:case 2:case 4:case 5:case 6:break;
 }
}
