#include "prelude.h"

#define AnimatedFieldActor_StepWander func_08039F14

typedef struct {u32 a,b,c;} WalkMap;      /* owner vtable slot 13 result */
typedef struct {i16 x1,y1,x2,y2;} CollisionBox;
typedef struct {i32 maxY,minY,minX,maxX,unused;WalkMap map;CollisionBox rect;i32 limit,z1,z2;} WanderBounds;
typedef struct {i32 dir;i16 px,py;i32 x,y;i16 timer;i8 mode;} WanderState;
extern i32 UpdateAnimationPlayback(void *);
extern i16 func_080AB1C0(i32);     /* random number in 0..arg-1 */
extern i32 sub_080AB7D4(i32,i32); /* re-orders a direction by a random step */
extern void sub_080AB88C(void *);
extern void sub_080AB900(void *);
extern void sub_080AB978(void *);
extern void sub_080AB9F4(void *);
static inline i32 GetMaxY(WanderBounds *b){i32 v=b->maxY,r;if(v>b->limit){sub_080AB88C(b);r=b->maxY;}else r=v;return r;}
static inline i32 GetMaxX(WanderBounds *b){i32 v=b->maxX,r;if(v>b->limit){sub_080AB9F4(b);r=b->maxX;}else r=v;return r;}
static inline i32 GetMinY(WanderBounds *b){i32 v=b->minY;if(v< -b->limit){sub_080AB900(b);v=b->minY;}return v;}
static inline i32 GetMinX(WanderBounds *b){i32 v=b->minX;if(v< -b->limit){sub_080AB978(b);v=b->minX;}return v;}
static inline void InitWanderBounds(WanderBounds *b,WalkMap *m,CollisionBox *r,i32 limit){
b->maxY=33;b->minY=-33;b->minX=-33;b->maxX=33;b->map=*m;b->rect=*r;b->limit=limit;b->z1=0;b->z2=0;
}
/* One random-walk step for an animation entity (AnimEntity080DDCC4 layout,
 * word0 = owner). While the embedded WanderState at entity+0x50 is in
 * walking mode, move by speed (16.16) in dir (0 down, 1 up, 2 left, 3
 * right) until the walk-area bounds (lazily re-measured via
 * sub_080AB88C/900/978/9F4 against the owner's collision map, +/-8 px
 * collision box) report the edge, or dir 3 clamps x at 580 pixels; then the
 * timer is zeroed so a new direction is drawn. The sprite animation at
 * entity+0x30 advances every frame unless byte +0x47 is set (which clears
 * itself); a frame change sets the redraw byte +0x44. When the timer runs
 * out, a new mode/direction is chosen at random (1/4 chance to stop) and 1
 * is returned so callers can switch to the matching animation. */
i32 AnimatedFieldActor_StepWander(u8 *o,WanderState *p,i32 speed){
WalkMap map;WanderBounds b;CollisionBox rect;

i32 result=0;
i32 x,y;
u8 *flag;
CollisionBox *rp;
i8 val;
void *owner;
owner=*(void **)o;
map=((WalkMap (*)(void *,i32))(*(void ***)owner)[13])(owner,0);
x=p->px;y=p->py;
rp=&rect;rp->x1=x-8;rp->y1=y-8;rp->x2=x+8;rp->y2=y+8;
InitWanderBounds(&b,&map,&rect,32);
switch(p->mode){case 0:break;case 1:
switch(p->dir){
case 0:if(GetMaxY(&b)<=1)goto stop;p->y+=speed;break;
case 1:if(GetMinY(&b)>=-1)goto stop;p->y-=speed;break;
case 2:if(GetMinX(&b)>=-1)goto stop;p->x-=speed;break;
case 3:if(GetMaxX(&b)<=1)goto stop;p->x+=speed;if((p->x>>16)>580){p->x=580<<16;goto stop;}break;
default:stop:p->timer=0;
}
break;}
p->px=p->x>>16;p->py=p->y>>16;
flag=o+71;
if(!*flag){if((i32)(UpdateAnimationPlayback(o+48)<<30)<0){flag=o+68;val=1;goto setflag;}}
else{val=0;setflag:*flag=val;}
p->timer--;
if(p->timer<0){i16 choice;choice=func_080AB1C0(3);if(choice==3)p->mode=0;else{p->mode=1;p->dir=sub_080AB7D4(p->dir,choice);}p->timer=func_080AB1C0(31)+16;result=1;}
return result;
}
