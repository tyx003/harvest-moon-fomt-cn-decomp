#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#define SceneAudio_IsBackgroundMusicActive func_08016560
/* HMcn semantic names: generated ABI aliases */
#define FieldSceneRuntime_MainUpdate func_080179C4
/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"

typedef struct __attribute__((packed)) {u8 value;} CtorFlag17C;
#define P(p,o) (*(u8 **)((u8 *)(p)+(o)))
#define W(p,o) (*(u32 *)((u8 *)(p)+(o)))
#define H(p,o) (*(u16 *)((u8 *)(p)+(o)))
#define B(p,o) (*((u8 *)(p)+(o)))
#define S(p,o) (*(i16 *)((u8 *)(p)+(o)))
#define V0(p,o) (((u32 (*)(void *))W(P(p,0),o))(p))
#define V1(p,o,a) (((u32 (*)(void *,u32))W(P(p,0),o))(p,(u32)(a)))
#define T0(p,o) (((u32 (*)(void *))W(P(p,20),o))(p))
#define T1(p,o,a) (((u32 (*)(void *,void *))W(P(p,20),o))(p,(void *)(a)))
#define T2(p,o,a,b) (((u32 (*)(void *,void *,u32))W(P(p,20),o))(p,(void *)(a),b))
i32 sub_0800E510(void *);
void sub_0800ED40(void *);
i32 D_08008CD8(void *);
void SoundManager_PlaySongById(void *,i32);
i32 sub_080A45D8(void *);
void sub_080A14B4(void *,void *,void *);
void *__builtin_new(i32);
void *sub_080A4A30(void *,void *,i32,void *,i32,i32,CtorFlag17C);
void *GetMapHeader(void *);
void Script_PlaySong(void *,i32,i32);
void SceneAudio_RefreshWorldBackgroundMusic(void *);
void sub_0801A150(void *,u32,u32,i32);
void sub_0803B2BC(void *);
void sub_080AB3B0(void *);
u32 UpdateAnimationPlayback(void *);
void D_0805E5A4(void *,i32);
void sub_080A5990(void *,i16,i16);
i32 SceneAudio_IsBackgroundMusicActive(void *);
i32 func_0809C02C(void *);
static inline void replaceOwned(u8 **slot,u8 *value) {
u8 *old=*slot;
if(value!=old && old) ((void (*)(void *,i32))W(P(old,36),8))(old,3);
*slot=value;
}
typedef struct {u8 weekday:3,year:5,season:2,day:5,unused:1;u32 hour:5,minute:6,rest:5;} Date17;
typedef struct {u8 weekday:3,year:5;} __attribute__((packed)) WY17;
typedef struct {u32 season:2,day:5,rest:1;} __attribute__((packed)) MD17;
typedef struct { Date17 *date; u8 tick; } Clk17;
static inline u8 Tick17(Clk17 *c, u32 zero) {
 u32 v; u32 lim=25;
 {u32 t=c->tick+1; if(t<lim){c->tick=t;return 0;}}
 c->tick=zero;
 {u32 m=c->date->minute+1;{u32 k=63;k&=m;c->date->minute=k;}v=m;}
 if((v&63)>59){
  c->date->minute=0;
  {u32 h=c->date->hour+1;c->date->hour=h;v=(u8)h&31;}
  if(v>23){
   c->date->hour=0;
   {u8 *dd=(u8*)c->date; MD17 *md=(MD17*)(dd+1); u32 dy=md->day+1; if(dy==30){MD17 t; t.season=md->season; t.season++; md->season=t.season; dy=0;} md->day=dy;}
   {u8 *d=(u8*)c->date; u32 yes=0; if(!(d[1]&127)) yes=1;
    if(yes){WY17 *e=(WY17*)d; u32 w=e->weekday+1; if(w>6){w=0; {u32 y=*(u8*)e>>3; if(y<=28) e->year=y+1;}} e->weekday=w;}}
  }
 }
 return 1;
}
static inline i16 coordinate(u8 *p) {u32 low=B(p,1)>>2;u32 high=H(p,2)&1023;return (high<<6)|low;}
static inline u32 updateAnim(u8 *p,u32 one,u32 zero) {
u32 v;
if(!B(p,63)){v=UpdateAnimationPlayback(p+40);if((i32)(v<<30)<0)B(p,60)=one;return v;}
B(p,63)=zero;return 2;
}
static inline u32 updateAnimZ(u8 *p,u32 one) {
u32 v;
if(!B(p,63)){v=UpdateAnimationPlayback(p+40);if((i32)(v<<30)<0)B(p,60)=one;return v;}
B(p,63)=0;return 2;
}
static inline void Msg17(u32 *out,u32 id,u32 arg){out[0]=id;out[1]=arg;}
static inline void Set3b(u8 *t,u32 y,u32 x){*t=x;t+=2;*t=y;t++;*t=x;}
static inline u8 *choose(u8 *range) {

u8 **it=(u8 **)P(range,0),**end=(u8 **)P(range,4);
while(it!=end){if(!(u8)D_08008CD8(*it))return *it;it++;}
return end[-1];
}
typedef struct {i16 x,y;} Point;
typedef struct {u8 kind:2,state:2,rest:4;} __attribute__((packed)) SB17;

static inline void Set3(u8 *t,u32 x,u32 y){*t=x;t+=2;*t=y;t++;*t=x;}
typedef struct { u8 *ptr; Point pos; u8 active,timer,flag; } St17;
static inline CtorFlag17C FlagV(u32 v){CtorFlag17C f;f.value=v;return f;}
static inline u8 *New17(void *res,u32 an,void *obj){return (u8*)sub_080A4A30(__builtin_new(0x40),res,an,obj,2,3,FlagV(0));}

typedef struct __attribute__((packed,aligned(2))) {u32 id:10;i32 x:16;i32 y:16;} Position;
static inline Point *setPoint(Point *p,i16 x,i16 y){p->x=x;p->y=y;return p;}
void FieldSceneRuntime_MainUpdate(u8 *a,u32 *input) {
CtorFlag17C flag;
Point point;
u32 msg[2],msg2[2];
struct {u32 value;u8 tick;} update;
i32 before;
u32 owner,tick,paused,i,hour,minute,kind,state,v;
u8 *r,*p,*base,*q,*newp;
u8 **it,**end,**slot;
before=sub_0800E510(P(a,0x1038)+0x1BD8);
if(B(a,0x10C8)){
B(a,0x10C8)=0;V1(a,60,75);
sub_0800ED40(P(a,0x1038)+0x1BD8);
{u8 *r=P(a,0x1038)+0x1CCC;u8 *obj;
if(!B(a,0x10C9)){
SoundManager_PlaySongById(choose((u8 *)V0(a,0x14C)),109);
if(sub_080A45D8(r)!=2){
base=P(a,0x1038);sub_080A14B4(base+0x1CD4,r,base+0x214C);
setPoint(&point,((Position *)r)->x,((Position *)r)->y);
{void *v,*resource;St17 *st;
v=(void *)V0(a,100);
st=(St17 *)(a+0x102C);resource=v;
st->pos=point;
replaceOwned(&st->ptr,0);
st->active=0;
{u8 *w=New17(resource,0x1A9,a);replaceOwned(&st->ptr,w);}}
}else{void **cb=(void **)(P(a,0)+320);u32 *out=msg;Msg17(out,571,0);((void (*)(void *,void *,i32))*cb)(a,out,0);}
}}
}
r=(u8 *)V1(a,64,0);{u8 *pp=P(a,4);
((void (*)(void *))W(P(pp,144),12))(pp);}
paused=B(GetMapHeader(P(P(a,4),4)),36);
owner=W(P(a,4),0);tick=0;
if(!B(a,0x103C)&&!B(P(a,0x1038),0x34C4)&&!paused&&!(u8)T0(r,152)){
if(Tick17((Clk17*)(a+0x1040),paused)){
v=W(P(a,0x1040),0);hour=(v<<11)>>27;minute=(v<<5)>>26;
if(hour==6&&minute==0){
if(!(u8)T2(r,100,0,10)){void **cb=(void **)(P(a,0)+320);u32 *out=msg2;out[0]=981;do{out[1]=minute;}while(0);((void (*)(void *,void *,i32))*cb)(a,out,2);}

}else{
sub_0801A150(a,hour,minute,0);
if(hour==20&&minute==0){Script_PlaySong(P(a,0x1054),0,158);SceneAudio_RefreshWorldBackgroundMusic(a);}
else if(hour==0&&minute==0)T2(r,100,0,3);
else if(hour==2&&minute==0)T2(r,100,0,4);
else if(hour==4&&minute==0)T2(r,100,0,5);
}tick=1;
}}
it=(u8 **)(a+8);end=(u8 **)(a+408);update.value=*input;((u8 *)&update)[4]=tick;
if(it!=end)do{u8 *e=*it;u8 *pp=e;if(e){if((u8)T0(e,40))T1(e,44,&update);
else if(!paused||owner==H(e,4))T1(pp,24,&update);}it++;}while(it!=end);

{u8 *x=P(a,0x107C);if(x)sub_0803B2BC(x);}
{u8 *x=P(a,0x1028);if(x)sub_080AB3B0(x);}
{u32 k=0;u8 **it2=(u8 **)(a+0x106C);
do{p=*it2;if(p){if(!B(p,63)){if((i32)(UpdateAnimationPlayback(p+40)<<30)<0)B(p,60)=1;}else B(p,63)=0;}it2++;k++;}while(k<=1);}
{u32 k=0;u8 **it2=(u8 **)(a+0x1074);
do{p=*it2;if(p){if(!B(p,63)){if((i32)(UpdateAnimationPlayback(p+40)<<30)<0)B(p,60)=1;}else B(p,63)=0;}it2++;k++;}while(k<=1);}
{u32 n=0;u8 **sl=(u8 **)(a+0x1088);u8 *qq=a+0x1080;
do{
 SB17 *b=(SB17 *)(qq+1);u32 kd=b->kind;
 if((u8)kd==1){
  i32 st=b->state;
  switch(st){
  case 0:{u8 *pp=P(qq,8);u32 vv=updateAnim(pp,kd,st);
   if((i32)(vv<<29)<0){b->state=1;pp=P(qq,8);D_0805E5A4(pp+40,2155);Set3b(pp+60,0,1);
B(qq,0)=120;}}break;
  case 1:{u32 vv=--B(qq,0);

   if(!vv){u8 *pp;b->state=2;pp=P(qq,8);D_0805E5A4(pp+40,2163);Set3(pp+60,st,vv);}}break;
  case 2:{u8 *pp=P(qq,8);u32 vv=updateAnimZ(pp,kd);

   if((i32)(vv<<29)<0){b->kind=0;{u8 **s=sl;u8 *v=0;u8 *old=P(qq,8);if(v!=old&&old)((void (*)(void *,i32))W(P(old,36),8))(old,3);*s=v;}
}}break;
  }
 }
 sl=(u8 **)((u8 *)sl+12);qq+=12;n++;
}while(n<=3);}
if(!B(a,0x103C)){u8 *pq=P(a,8);sub_080A5990(P(a,4),S(pq,10),S(pq,14));}
if(sub_0800E510(P(a,0x1038)+0x1BD8)!=before&&(u8)SceneAudio_IsBackgroundMusicActive(P(a,0x1054))&&!(u8)func_0809C02C(P(a,0x1038)+0x214C))SceneAudio_RefreshWorldBackgroundMusic(a);
}
