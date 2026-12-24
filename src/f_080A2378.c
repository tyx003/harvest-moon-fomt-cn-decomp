/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC

extern u8 D_081044B0[];
extern u8 D_081044F8[];
extern u8 D_0810451C[];
extern u8 D_08104568[];
extern u8 D_081045B0[];
extern u8 D_081045FC[];
extern u8 D_08104644[];
extern u8 D_0810468C[];
extern u8 D_081046D8[];
extern u8 D_08104718[];
extern u8 D_08104760[];
extern u8 D_081047AC[];
extern u8 D_081047F8[];
extern u8 D_08104840[];
extern u8 D_08104864[];
extern u8 D_08104888[];
extern u8 D_081048A8[];
extern u8 D_081048DC[];
extern u8 D_081048FC[];
extern u8 D_0810491C[];
i32 SceneContext_GetInput(void*); i32 SceneContext_GetResourceQueue(void*); i32 SceneContext_GetDisplayRegs(void*); i32 SceneContext_GetTaskQueue(void*); i32 SceneContext_GetEvents(void*);
u32 func_08050AC8(void*,i32,i32,i32,i32,i32,void*);
void func_08050AF4(void*); void func_08050B0C(void*); void func_08050B54(void*,void*,i32,void*);
i32 func_0809FE54(void*); i32 func_0809F874(void*,i32);
/* Advances the message menu and opens the text for its selected entry. */
void func_080A2378(u8 *menu) {
void *controller; i32 world,menuState,inputState,viewState,clockState; u8 *farmState; void *selection;
controller=*(void**)(menu+16); world=SceneContext_GetInput(menu); menuState=SceneContext_GetResourceQueue(menu); inputState=SceneContext_GetDisplayRegs(menu); viewState=SceneContext_GetTaskQueue(menu); clockState=SceneContext_GetEvents(menu); selection=menu+20;
switch(func_08050AC8(controller,world,menuState,inputState,viewState,clockState,selection)) {
case 0: if(*(i8*)(menu+534)==0){func_08050AF4(*(void**)(menu+16)); *(i8*)(menu+534)=3;} else *(i8*)(menu+534)=2; break;
case 3: if(*(i8*)(menu+534)==5){func_08050B0C(*(void**)(menu+16)); *(i8*)(menu+534)=1;} else if(*(i8*)(menu+534)==3) {
*(i8*)(menu+534)=5;
switch(*(u16*)(menu+536)) {
case 0: func_08050B54(*(void**)(menu+16),D_081044B0,0,menu+540); break;
case 1: func_08050B54(*(void**)(menu+16),D_081044F8,0,menu+540); break;
case 2: func_08050B54(*(void**)(menu+16),D_0810451C,0,menu+540); break;
case 3: func_08050B54(*(void**)(menu+16),D_08104568,0,menu+540); break;
case 4: func_08050B54(*(void**)(menu+16),D_081045B0,0,menu+540); break;
case 5: func_08050B54(*(void**)(menu+16),D_081045FC,0,menu+540); break;
case 6: func_08050B54(*(void**)(menu+16),D_08104644,0,menu+540); break;
case 7: func_08050B54(*(void**)(menu+16),D_0810468C,0,menu+540); break;
case 8: func_08050B54(*(void**)(menu+16),D_081046D8,0,menu+540); break;
case 9: func_08050B54(*(void**)(menu+16),D_08104718,0,menu+540); break;
case 10: func_08050B54(*(void**)(menu+16),D_08104760,0,menu+540); break;
case 11: func_08050B54(*(void**)(menu+16),D_081047AC,0,menu+540); break;
case 12: func_08050B54(*(void**)(menu+16),D_081047F8,0,menu+540); break;
case 13: func_08050B54(*(void**)(menu+16),D_08104840,0,menu+540); break;
case 14: func_08050B54(*(void**)(menu+16),D_08104864,0,menu+540); break;
case 15: func_08050B54(*(void**)(menu+16),D_08104888,0,menu+540); break;
case 16: func_08050B54(*(void**)(menu+16),D_081048A8,0,menu+540); break;
case 17: farmState=*(u8**)(menu+8)+0x1cd4; *(i32*)(menu+548)=func_0809F874(farmState,func_0809FE54(farmState)); func_08050B54(*(void**)(menu+16),D_081048DC,0,menu+540); break;
case 18: func_08050B54(*(void**)(menu+16),D_081048FC,0,menu+540); break;
default: func_08050B54(*(void**)(menu+16),D_0810491C,0,menu+540); break; } } break; case 1: case 2: case 4: case 5: case 6: break; } }
