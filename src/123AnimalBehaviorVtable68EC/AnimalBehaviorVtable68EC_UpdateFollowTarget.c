#define AnimalBehaviorVtable68EC_UpdateFollowTarget func_080390A4
#include "prelude.h"

#define PTR_AT(p,actor) (*(void**)((u8*)(p)+(actor)))
#define U16_AT(p,actor) (*(u16*)((u8*)(p)+(actor)))
#define S16_AT(p,actor) (*(i16*)((u8*)(p)+(actor)))
#define BYTE_AT(p,actor) (*(u8*)((u8*)(p)+(actor)))
typedef struct {u32 duration:16;u32 mode:8;u32 id:8;} Cmd;
typedef struct {Cmd followCommand;struct {Cmd a,b;} cc;Cmd waitCommand,idleCommand;} Loc;
void *_call_via_r2(void**,i32,void*);i32 _call_via_r1(void*,void*);
i32 func_0801FE58(void*,i32);i32 func_08031F2C(void*);
i32 func_08038EC8(void*,i32,i32,i32);i32 func_08038F54(i32,i32);
i32 func_0809BA98(void*);void func_0809BAD8(void*,i32*);
void func_0809BAE4(void*,i32*);void func_0809BAF4(void*,i32*);
u32 func_080AB1C0(i32);i32 func_080AB678(i32,i32,i32,i32,i32,i32);
static inline i32 Abs(i32 x){if(x<0)x=-x;return x;}
/* Follows the selected actor while in range, or chooses a fallback activity. */
void AnimalBehaviorVtable68EC_UpdateFollowTarget(void *unused,u8 *actor,i32 movementLimit){
Cmd followCommand;struct {u32 a:16,b:16;u32 c:16,d:8,e:8;} cc;Cmd waitCommand;struct {u32 a:16,b:16;} idleCommand;
void *followState,*manager,*target;void *managerVtable;void *followRecord;u8 *followData;
i32 followCount,retargetTimer,x,y,targetX,targetY,facing,alternateTargetId;u32 currentFacing;
followRecord=PTR_AT(actor,0x34);followData=(u8*)followRecord+16;manager=PTR_AT(actor,0);
followCount=BYTE_AT(followData,6);retargetTimer=U16_AT(followRecord,16);
if(retargetTimer){retargetTimer--;if(retargetTimer==0 && followCount)followCount--;}
managerVtable=PTR_AT(manager,0);target=_call_via_r2(manager,BYTE_AT(followData,7),PTR_AT(managerVtable,64));
if(!target)goto fallback;
if(U16_AT(target,4)!=U16_AT(actor,4))goto fallback;
if(!(u8)_call_via_r1(target,PTR_AT(PTR_AT(target,20),96)))goto fallback;
x=S16_AT(actor,10);y=S16_AT(actor,14);targetX=S16_AT(target,10);targetY=S16_AT(target,14);
if(followCount && (Abs(targetX-x)>15 || Abs(targetY-y)>15)){
if(!retargetTimer || (Abs(S16_AT(followData,2)-x)<=15 && Abs(S16_AT(followData,4)-y)<=15)){
if((u8)func_08038F54(x,y)){
facing=0;if(y>=targetY)facing=1;
if(BYTE_AT(actor,32)!=facing)func_08031F2C(actor);
}else{
currentFacing=BYTE_AT(actor,32);facing=func_080AB678(x,y,targetX,targetY,movementLimit,currentFacing);
if(BYTE_AT(actor,32)!=facing)func_08031F2C(actor);
}
retargetTimer=func_080AB1C0(30)+1;
S16_AT(followData,2)=targetX;S16_AT(followData,4)=targetY;
}
BYTE_AT(followData,6)=followCount;U16_AT(followData,0)=retargetTimer;
return;
}
followCommand.duration=36;followCommand.mode=1;followCommand.id=BYTE_AT(followData,7);
func_0809BAF4(followRecord,(i32*)&followCommand);func_0801FE58(actor,171);return;
fallback:
followState=PTR_AT(actor,52);alternateTargetId=100;
if(func_0809BA98(followState))alternateTargetId=func_08038EC8(PTR_AT(actor,0),U16_AT(actor,4),S16_AT(actor,10),S16_AT(actor,14));
else func_0801FE58(actor,170);
if(alternateTargetId!=100){
if(func_080AB1C0(100)<=69){
cc.a=0;
cc.d=func_080AB1C0(8)+3;cc.e=alternateTargetId;
func_0809BAE4(followState,(i32*)&cc);
}else{
waitCommand.duration=func_080AB1C0(60)+120;waitCommand.mode=0;waitCommand.id=alternateTargetId;
func_0809BAF4(followState,(i32*)&waitCommand);
}
}else{
idleCommand.a=180;func_0809BAD8(followState,(i32*)&idleCommand);
}
}
