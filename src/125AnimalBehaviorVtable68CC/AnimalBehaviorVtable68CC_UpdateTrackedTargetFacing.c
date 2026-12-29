#define AnimalBehaviorVtable68CC_UpdateTrackedTargetFacing func_0803949C
#include "prelude.h"

typedef struct {u32 timer:16, delay:7, select:1, cool:8;} ApproachState;
typedef struct {u32 duration:16, ticks:8, targetId:8;} WaitCmd;
typedef struct {u32 duration:16, unused0:16; WaitCmd r;} WalkCmd;
i32 func_0801FE58(void*,i32); void func_08031F2C(void*,i32);i32 func_0803215C(void*);
i32 func_08038EC8(void*,u16,i16,i16); i32 func_0809BA98(void*);
i32 func_0809BAD8(void*,void*);i32 func_0809BAE4(void*,void*);i32 func_0809BAF4(void*,void*);
u32 func_080AB1C0(i32);i32 func_080AB890(i32,i32,i32,i32,i32,i32);
#define F(p,t,n) (*(t*)((u8*)(p)+(n)))

/* Approach-state handler of a wandering animal's AI (see the animal AI family
 * note in context.h). The packed word at AI+0x10 is {u16 timer; u8 delay:7,
 * select:1; u8 cooldown}. While the timer runs, the animal keeps turning to
 * face the tracked animal (id 43 while the select bit is set, else id 0,
 * resolved through the scene's +0x40 lookup) whenever its cooldown expires,
 * picking a new random 1..30 tick cooldown each time. When the timer reaches
 * zero, or the tracked animal is gone or of another kind, it stops moving
 * (func_0803215C) and schedules the next behaviour with the family's shared
 * tail: 70% walk-to-target for 3..10 ticks, 30% wait 120..179 ticks, else
 * idle 180 ticks; song 0xAA plays instead when affection is already zero. */
void AnimalBehaviorVtable68CC_UpdateTrackedTargetFacing(void *unused,u8 *actor,i32 moveLimit){
WalkCmd walk; WaitCmd wait,idle; u8 *ai,*aiBase,*state,*scene,*target;u32 timer,delay,cool,word; i32 lookupId,nextId; void *vtable; i32 x,y,targetX,targetY; i32 newFacing,facing;
aiBase=F(actor,u8*,52);state=aiBase+16;scene=F(actor,u8*,0);
timer=F(aiBase,u16,16);if(timer)timer--;
word=F(aiBase,u32,16);delay=((ApproachState*)state)->delay;if(delay)delay--;
cool=state[3];if(cool)cool--;
if(timer){
vtable=F(scene,void*,0);lookupId=((ApproachState*)state)->select ? 43 : 0;
target=((u8*(*)(void*,i32))F(vtable,void*,64))(scene,lookupId);
if(target && F(target,u16,4)==F(actor,u16,4)){
if(!cool){
x=F(actor,i16,10);y=F(actor,i16,14);targetX=F(target,i16,10);targetY=F(target,i16,14);facing=actor[32];newFacing=func_080AB890(x,y,targetX,targetY,moveLimit,facing);if(actor[32]!=newFacing)func_08031F2C(actor,newFacing);
cool=func_080AB1C0(30)+1;
}
((ApproachState*)state)->timer=timer;((ApproachState*)state)->delay=delay;((ApproachState*)state)->cool=cool;return;
}}
func_0803215C(actor);ai=F(actor,u8*,52);nextId=100;
if(func_0809BA98(ai))nextId=func_08038EC8(F(actor,void*,0),F(actor,u16,4),F(actor,i16,10),F(actor,i16,14));
else func_0801FE58(actor,170);
if(nextId!=100){
if(func_080AB1C0(100)<=69){
walk.duration=0;
walk.r.ticks=func_080AB1C0(8)+3;walk.r.targetId=nextId;
func_0809BAE4(ai,&walk);
}else{
wait.duration=func_080AB1C0(60)+120;wait.ticks=0;wait.targetId=nextId;
func_0809BAF4(ai,&wait);
}
}else{idle.duration=180;func_0809BAD8(ai,&idle);}
}
