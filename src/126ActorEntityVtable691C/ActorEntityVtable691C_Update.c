#include "prelude.h"

#define ActorEntityVtable691C_Update func_080397F4
extern i32 func_08039AF0(void *, i32);
extern i32 func_08039AE0(void *, i32);


typedef struct {i16 x,y;} Point;
typedef struct __attribute__((packed,aligned(2))) {u32 id:10;u32 xlo:6;u32 xhi:10;u32 ylo:6;u32 yhi:10;} RecordBits;
typedef struct {i32 a,b,c,d,e; i32 data[3]; i32 pos[2]; i32 size,z1,z2;} MoveBounds;
typedef struct AActorEntity39 {void **scene; u16 id; u8 pad6[10]; void *owned; void **posVt; u8 pad18[8]; u8 facing; u8 pad21; u16 anim; u16 timer,reload; u8 pad28[8]; u8 flag; u8 pad31[3]; struct {i32 a,b,c,index;} *state; void **handlers[5]; i32 last,lastFacing;} ActorEnt39;
void *func_080D30C8(void*,void*);
void *sub_080D3960(void*,void*,void*);
void _call_via_r3(void*,void*,i32,void*);
#define func_080D30C8(a,f) ((void *(*)(void*))(f))(a)
#define sub_080D3960(a,b,f) ((void *(*)(void*,void*))(f))(a,b)

void func_080D314C(void*,void*,i32);
void func_0801FE14(void*,i32);
void func_0801FE58(void*,i32);
void sub_08020184(void*,void*);
void sub_08032130(void*,void*);
void func_08031F44(void*,u16);
i32 func_08038EC8(void*,i32,i16,i16);
u8 func_08038F54(i16,i16);
void func_0809BAE4(void*,void*);
u32 func_080AB1C0(i32);
void sub_080ABAC0(void*,void*,i32);
static inline Point *InitSpot(Point *p,i16 x,i16 y) {p->x=x;p->y=y;return p;}
static inline void PackRecord(RecordBits *p,i32 id,i32 x,i32 y) {
u32 a,b;
p->id=id;a=(u32)x<<16;p->xlo=(a>>16)&63;p->xhi=a>>22;b=(u32)y<<16;p->ylo=(b>>16)&63;p->yhi=b>>22;
}
typedef struct{i32 v[2]; struct{u8 q[3];} e[0];} Vec2;
typedef struct{i32 v[3];} Vec3;
static inline Vec2 *const AsVec2(void*p){return (Vec2*)p;}
static inline Vec3 *const AsVec3(void*p){return (Vec3*)p;}
/* Per-frame update of an AActorEntity. (1) Random event, gated by config[4] and
 * skipped by kind-2 actors: on location 20 (scene query vt 0x51: word+0xA & 0x7FF == 20,
 * word0 == 0) pick spot (264,720) or (340,-16); if a kind-2 actor stands near that spot
 * (func_08038EC8, 100 = none) and a 15% roll passes, teleport this actor onto the spot
 * with the serialized position record (sub_08032130, facing dir 1), write the 8-byte
 * state record {0,0, 3..10, nearest kind-2 index} into the state block (+0x10, mode
 * word 2 = handler slot 2), and play song 171 once (latch byte +0x30, func_0801FE58).
 * (2) For kinds != 564: fetch this kind's 3-word shape (scene vt 13), read the 8-byte
 * fixed-point position (posVt slot 3), build the move descriptor MoveBounds {+33/-33 y,
 * -33/+33 x extents, shape, position, limit 32}, merge in the positions of scene objects
 * 0 and 74 when they share this actor's kind (sub_080ABAC0), then run the active handler
 * (handlers[state->index]): its vt slot 2 gets (handler, actor, descriptor) and vt slot 3
 * returns the state value. When the value or facing changed, set the walk velocity
 * (func_0801FE14 with the speed from func_08039AF0: value 1 = 0.5px, 2 = 1px, else 0 in
 * 16.16) and, on a new value, switch animation to func_08039AE0's per-value anim id.
 * Finally step the position by the velocity with sub_08020184's clamp to the descriptor
 * bounds (skipped while in states 1-2, facing up/down, at the two map-exit zones checked
 * by func_08038F54). Ends by clearing the song latch, ticking timer (reloading from
 * +0x26 at zero) and ticking the owned sub-object (its vt slot 3). */
void ActorEntityVtable691C_Update(ActorEnt39 *actor,u8 *config) {
 struct {
 union {struct {union {RecordBits bits; i32 words[2];} tmp;
 struct {u8 bytes[6];u8 status;} record;} serial; i32 words[4];} scratch;
 MoveBounds bounds;
 Point spot,spotCopy;
 struct {u16 a,b;u16 c;u8 d,e;} stateRec;
 i32 pos[2],otherPos1[2],otherPos2[2];
 } st; i32 nearestIndex;
 void **scene;
 u8 *sceneInfo;
 u16 kindId;
 ActorEnt39 *otherActor;
 void **h;
 i32 stateValue,limit32,zero;
 u8 facing;
 void *clampBounds; MoveBounds *bounds;
 scene=(void**)actor->scene;
 if(config[4] && actor->id!=2) {
 sceneInfo=func_080D30C8(scene,(*((void***)scene))[0x144/4]);
 if((*(u16*)(sceneInfo+10)&0x7ff)==20 && *(i32*)sceneInfo==0) {
 if(func_080AB1C0(2)) {InitSpot(&st.spot,264,720);} else {InitSpot(&st.spot,340,-16);}
 st.spotCopy=st.spot;
 {Point *pt;pt=&st.spotCopy;nearestIndex=func_08038EC8(scene,2,pt->x,pt->y);
 if(nearestIndex!=100 && func_080AB1C0(100)<=14) {
 PackRecord(&st.scratch.serial.tmp.bits,2,pt->x,pt->y);
 {u8 faceDir;u8 *rec;rec=(u8*)&st.scratch.serial.record;faceDir=1;func_080D314C(rec,&st.scratch.serial.tmp.bits,6);rec[6]=faceDir;}
 sub_08032130(actor,&st.scratch.serial.record);
 {u32 mask=0xffff0000;((u32*)&st.stateRec)[0]&=mask;}{u8 countdown;u32 shifted,mask,word,result,hi;u32 *stateWords;countdown=func_080AB1C0(8)+3;shifted=(countdown&255)<<16;mask=0xff00ffff;stateWords=(u32*)&st.stateRec;word=stateWords[1];word&=mask;word|=shifted;stateValue=nearestIndex;hi=stateValue<<24;word&=0xffffff;word|=hi;stateWords[1]=word;func_0809BAE4(actor->state,stateWords);}func_0801FE58(actor,171);
 }}}}
 kindId=actor->id;
 if(kindId!=564) {
 *AsVec3(&st.scratch)=((Vec3(*)(void*,i32))(*((void***)scene))[13])(scene,kindId);
 sub_080D3960(st.pos,actor,actor->posVt[3]);
 bounds=&st.bounds;limit32=32;zero=0;bounds->a=33;bounds->b=-33;bounds->c=-33;bounds->d=33;
 {struct {i32 a,b,c;} *dst,*src;dst=(void*)bounds->data;src=(void*)&st.scratch;*dst=*src;}
 {i32 x=st.pos[0],y=st.pos[1];st.bounds.pos[0]=x;st.bounds.pos[1]=y;}
 bounds->size=limit32;bounds->z1=zero;bounds->z2=zero;
 otherActor=sub_080D3960(actor->scene,0,((void**)*actor->scene)[16]);
 if(otherActor && otherActor->id==kindId) {{void **v2=otherActor->posVt;*AsVec2(st.otherPos1)=((Vec2(*)(void*))v2[3])(otherActor);}sub_080ABAC0(&st.bounds,st.otherPos1,0);}
 otherActor=sub_080D3960(actor->scene,(void*)74,((void**)*actor->scene)[16]);
 if(otherActor && otherActor->id==kindId) {{void **v2=otherActor->posVt;*AsVec2(st.otherPos2)=((Vec2(*)(void*))v2[3])(otherActor);}sub_080ABAC0(&st.bounds,st.otherPos2,0);}
 {void **handler=*(void***)((u8*)actor + 0x38 + (actor->state->index<<2));
 _call_via_r3(handler,actor,(i32)&st.bounds,((void**)*handler)[2]);}
 {void **handler=*(void***)((u8*)actor + 0x38 + (actor->state->index<<2));
 stateValue=(i32)sub_080D3960(handler,actor,((void**)*handler)[3]);}
 facing=actor->facing;
 if(stateValue!=actor->last || facing!=actor->lastFacing) func_0801FE14(actor,func_08039AF0(actor,stateValue));
 if(stateValue!=actor->last) { i32 next=((i32 (*)(void *, i32))func_08039AE0)(actor,stateValue); if(actor->anim!=next) ((void(*)(void*,i32))func_08031F44)(actor,next); }
 actor->last=stateValue;actor->lastFacing=facing;
 clampBounds=&st.bounds;
 {i32 idx=actor->state->index;u8 facingNow=actor->facing;
 if((u32)(idx-1)<=1 && facingNow<=1 && func_08038F54(*(i16*)((u8*)actor+10),*(i16*)((u8*)actor+14))) clampBounds=0;}
 sub_08020184(actor,clampBounds);
 }
 actor->flag=0;
 if(actor->timer) actor->timer=actor->timer-1; else actor->timer=actor->reload;
 if(actor->owned) func_080D30C8(actor->owned,(*(void***)((u8*)actor->owned+4))[3]);
}
