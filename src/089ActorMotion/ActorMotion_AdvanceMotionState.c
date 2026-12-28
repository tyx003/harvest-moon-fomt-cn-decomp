#include "prelude.h"
#define ActorMotion_AdvanceMotionState func_0802B808
#undef EC
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 flag; i32 x,y,dx,dy,z,dz; } Motion;
static inline void InitMotion(Motion *m, i32 z, u32 *v) { m->x=*v; m->y=*v; m->z=z; }
static inline int IsAnimDone(u8 *p){ return *(u16*)(p+0x24)==0; }

/* ActorMotion_AdvanceMotionState: state machine of an AActorEntity's motion module, gated
 * by the active byte at +0x54 (its frame tick UpdateActorMotionFrame calls
 * this, then refreshes the entity animation). States: 0 idle (clears the
 * active byte). 1 hop: advance x/y by the velocities in the Motion record at
 * +0x38 and apply 16.16 gravity (0x4AAA/frame) to its z; once the entity's
 * animation counter at +0x24 runs out, report the landing to the owner (word
 * 0) through vtable slot +0xBC with a packed {anim id, x, y} descriptor offset
 * 20px toward the facing byte at +0x20, together with the word at +0x56, then
 * idle. 2 wait for the animation to finish, then idle. 3 wait for the
 * animation, then relaunch the hop from height 0x150000 with x=y=0 and set the
 * byte at +0x59. 4 count the byte at +0x35 down to zero, then idle. */
void ActorMotion_AdvanceMotionState(u8 *entity) {
 Motion *motion,*motion3; i32 z,x,y; volatile AnimDesc0809 landing;AnimDesc0809 *desc;
 switch(entity[0x34]) {
 case 0: entity[0x54]=0; break;
 case 1:
 motion=(Motion*)(entity+0x38);
 motion->x+=motion->dx; motion->y+=motion->dy; motion->dz-=0x4AAA; z=motion->z+motion->dz;
 if(z>0) motion->z=z; else {motion->z=0;motion->dz=0;}
 if(IsAnimDone(entity)){
 entity[0x34]=0; x=*(i16*)(entity+10);y=*(i16*)(entity+14);
 switch(entity[0x20]){case 0:y+=20;break;case 1:y-=20;break;case 2:x-=20;break;case 3:x+=20;break;}
 { u16 animId=*(u16*)(entity+4); desc=(AnimDesc0809*)&landing;desc->f0=animId; } { u32 ux=(u16)x; desc->f1=ux&63;desc->f2=ux>>6; }{ u16 uy=(u16)y; desc->f3=uy&63;desc->f4=uy>>6; }
 ((void (*)(void*,void*,u32))(*(u32*)(*(u32*)*(u32*)entity+0xBC)) )(*(void**)entity,(void*)&landing,*(u16*)(entity+0x56));
 ((Motion*)(entity+0x38))->flag=0;entity[0x59]=0;
 } break;
 case 2: if(IsAnimDone(entity)){entity[0x34]=0;entity[0x38]=0;entity[0x59]=0;}break;
 case 3: if(IsAnimDone(entity)){u32 zero; motion3=(Motion*)(entity+0x38); zero=0;InitMotion(motion3,0x150000,&zero);entity[0x34]=zero;entity[0x59]=1;}break;
 case 4: if(--entity[0x35]==0){entity[0x34]=0;entity[0x38]=0;}break;
 }
}
