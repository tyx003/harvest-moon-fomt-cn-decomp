#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u32 solid:1; u32 rest:31; } CollisionTile;
typedef struct { CollisionTile *tiles; u8 *indices; u16 width; u16 height; } CollisionMap;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08039F14(void*,void*,i32);
void func_0805E5A4(void*,i32);
i32 func_080AB890(i32,i32,i32,i32,void*,i32);
void *func_080D30CC(void*,i32,void*);
void func_080D30D0(void*,void*,i32,void*);
typedef struct { i32 a,b,c; } CollisionMap630; /* from owner vtable slot 13 (same as func_08039F14's map) */
typedef struct {i16 x1,y1,x2,y2;} WanderRect630;
typedef struct {i32 maxY,minY,minX,maxX,pad;CollisionMap630 map;WanderRect630 rect;i32 limit,z1,z2;} WanderBounds630; /* func_08039F14's bounds block */
static inline void SetEntityAnimSeq(u8*p,i32 n){if(*(u16*)(p+4)!=n){func_0805E5A4(p+0x30,n);p[0x44]=1;p[0x46]=0;p[0x47]=1;*(u16*)(p+4)=n;}}
static inline void MakeWanderRect(WanderRect630*r,i32 x,i32 y){r->x1=x-8;r->y1=y-8;r->x2=x+8;r->y2=y+8;}
static inline void SetEntityAnimSeqWalk(u8*p,i32 n){u8*q;u32 zero;if(*(u16*)(p+4)!=n){func_0805E5A4(p+0x30,n);{u8*q0=p+0x44;u8*q1;u8*q2;zero=0;*q0=1;q1=q0+2;*q1=zero;q2=q1+1;*q2=1;}*(u16*)(p+4)=n;}}
static inline void SetEntityAnimSeqIdle(u8*p,i32 n,i32 zero){u8*q;if(*(u16*)(p+4)!=n){func_0805E5A4(p+0x30,n);{u8*q0=p+0x44;u8*q1;u8*q2;*q0=1;q1=q0+2;*q1=zero;q2=q1+1;*q2=1;}*(u16*)(p+4)=n;}}
/* Pet-style wander AI on an AnimEntity080DDCC4: word0 is the owner (vtable
 * slot +0x40 returns the tracked target, slot +0x34 the collision map). While
 * the target stands within 15 px of the entity's (+0x54,+0x56) position, pick
 * the direction toward it (func_080AB890), play the walking animation
 * (dir+0x8F9) and reset the 60-frame approach timer. func_08039F14 then moves
 * the entity every frame at speed 0x8000 (16.16); whenever it draws a new
 * random direction, switch to the facing animation (dir+0x8F5, mode 0) or the
 * walking one (dir+0x8F9, mode 1). The two animation helpers stay separate
 * spellings on purpose: they fix the register allocation of the flag stores. */
void func_080DCD98(u8*p){
CollisionMap630 map; WanderBounds630 bounds; WanderRect630 rect;
u8 *owner,*target;WanderBounds630 *c; i32 tgy,tgx,d,oldDir,newDir,seq;i32 px,py; i32 mode;
owner=*(u8**)p;
target=func_080D30CC(owner,0,*(void**)(*(u8**)owner+0x40));
if(target){
tgx=*(i16*)(target+10);tgy=*(i16*)(target+14);
d=tgx-*(i16*)(p+0x54);if(d<0)d=-d;
if(d<=15){
d=tgy-*(i16*)(p+0x56);if(d<0)d=-d;
if(d<=15){
map=((CollisionMap630(*)(u8*,i32))(*(void**)(*(u8**)owner+0x34)))(owner,0);
px=*(i16*)(p+0x54);py=*(i16*)(p+0x56);
MakeWanderRect(&rect,px,py);
{i32 k32=32;c=&bounds;c->maxY=33;c->minY=-33;c->minX=-33;c->maxX=33;
bounds.map=map;{WanderRect630 *rp=&bounds.rect; *rp=rect;}c->limit=k32;c->z1=0;c->z2=0;}
oldDir=*(i32*)(p+0x50);
newDir=func_080AB890(*(i16*)(p+0x54),*(i16*)(p+0x56),tgx,tgy,&bounds,oldDir);
*(i32*)(p+0x50)=newDir;
if(oldDir!=newDir || *(i8*)(p+0x62)==0){seq=newDir+0x8f9;SetEntityAnimSeq(p,seq);}
p[0x62]=1;*(u16*)(p+0x60)=60;
}}}
if(func_08039F14(p,p+0x50,0x8000)){
mode=*(i8*)(p+0x62);if(mode==0){seq=*(i32*)(p+0x50)+0x8f5;SetEntityAnimSeqIdle(p,seq,mode);}
else{seq=*(i32*)(p+0x50)+0x8f9;SetEntityAnimSeqWalk(p,seq);}
}
}
