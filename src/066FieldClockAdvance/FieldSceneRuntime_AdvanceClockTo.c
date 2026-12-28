#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#define SceneAudio_IsBackgroundMusicActive func_08016560
#define FieldSceneRuntime_AdvanceClockTo func_0801E834
#include "prelude.h"

extern u32 D_080EFFA8[],D_080EFFD0[];
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void *_call_via_r1(void*,void*);
void _call_via_r2(void*,void*,void*);
u8 SceneAudio_IsBackgroundMusicActive(void*);
u8 func_0809C02C(void*);
u8 *GetMapHeader(i32);
void sub_0801A150(void*,u32,u32,i32);
void SceneAudio_RefreshWorldBackgroundMusic(void*);
typedef struct {u8 weekday:3,year:5,season:2,day:5,unused:1;u32 hour:5,minute:6,rest:5;} EADate;
typedef struct {u8 weekday:3,year:5;} __attribute__((packed)) EAWY;
typedef struct {u32 season:2,day:5,rest:1;} __attribute__((packed)) EAMonthDay;
typedef struct {u8 season:2,day:5,rest:1;struct{u8 q[3];} e[0];} __attribute__((packed)) EATemp;
#define MD(d) ((EAMonthDay*)((u8*)(d)+1))
#define WY(d) ((EAWY*)(d))
typedef struct { EADate *date; u8 tick;} EAClock;
typedef struct {u32 count;void *items[100];} EAList;
typedef struct {u32 zero;u8 flag;} EAContext;
static inline void EAAdd(EAList *l,void *p) {
 if(l->count<=99) {void **slot;slot=&l->items[l->count];if(slot)*slot=p;l->count++;}
}
static inline void **EAEnd(EAList *l) {return &l->items[l->count];}
static inline u32 EAFirst(EADate *date,EATemp *other) {return (*((u8*)date+1)&127)==(*(u8*)other&127);}
static inline u8 EATick(EAClock *c) {
 u32 v;u32 lim=25;
 EAMonthDay temp1,temp2;
 {u32 t=c->tick+1;
 if(t<lim) {c->tick=t;return 0;}}
 c->tick=0;
 {u32 m=c->date->minute+1;{u32 k;k=63;k&=m;c->date->minute=k;}v=m;}
 if((v&63)>59){
 c->date->minute=0;
 {u32 h=c->date->hour+1;c->date->hour=h;v=(u8)h&31;}
 if(v>23){
 c->date->hour=0;
 {EADate *dd=c->date;u32 dy=MD(dd)->day+1;
 if(dy==30){temp1.season=MD(dd)->season;temp1.season++;MD(dd)->season=temp1.season;dy=0;}
 MD(dd)->day=dy;}
 temp2.season=0;temp2.day=0;
 {EADate *d=c->date;
 if(EAFirst(d,(void *)&temp2)) {
  EADate *e=d;u32 w=WY(e)->weekday+1;
  if(w>6){w=0;if((*(u8*)e>>3)<=28)WY(e)->year++;}
  WY(e)->weekday=w;
 }}
 }
 }
 return 1;
}
void FieldSceneRuntime_AdvanceClockTo(u8 *o,u16 *goal) {
 struct {EAList first,second;EAContext ctx;} frame;
 u16 *current;
 u32 active;
 void **begin,**end,**it,**last1,**last2;
 EAContext *context;
 void **start;
 void *p;u32 x;
 EAClock *clock;
 current=(u16*)(*(u8**)(o+0x1038)+0x12);
 active=o[0x103c];
 if(active)_call_via_r1(o,(*(void***)o)[0x128/4]);
 begin=(void**)(o+8);end=(void**)(o+0x198);
 it=begin;p=0;start=it;x=*(u32*)goal;context=&frame.ctx;
 for(;it!=end;it++) {void *q1=*it;if(q1)_call_via_r1(q1,(*(void***)((u8*)q1+0x14+HZ(x+(u32)q1)))[5]);}
 frame.first.count=0;
 {u32 i;u32 *table;void **base;for(i=0,base=start,table=D_080EFFA8;i<=9;table++,i++){void *q2=*(void**)((u32)base+(*table<<2));if(q2)EAAdd(&frame.first,q2);}}
 last1=EAEnd(&frame.first);
 frame.second.count=0;
 {u32 j;for(j=0;j<=35;j++){p=*(void**)((u32)start+(D_080EFFD0[j]<<2));if(p)EAAdd(&frame.second,p);}}
 last2=EAEnd(&frame.second);
 {u32 z=0;frame.ctx.zero=z;context->flag=z;}
 clock=(EAClock*)(o+0x1040);
 for(;;) {
  while(!EATick(clock)) {
   for(it=frame.first.items;it!=last1;it++){void *q=*it;_call_via_r2(q,context,(*(void***)((u8*)q+0x14))[6]);}
  }
  context->flag=1;
  for(it=frame.second.items;it!=last2;it++){void *q=*it;_call_via_r2(q,context,(*(void***)((u8*)q+0x14))[6]);}
  if((*goal&0x7ff)==(*current&0x7ff))break;
  context->flag=0;
 }
 for(it=begin;it!=end;it++){void *p;p=*it;if(p)_call_via_r1(p,(*(void***)((u8*)p+0x14))[4]);}
 if(active)_call_via_r1(o,(*(void***)o)[0x124/4]);
 if(GetMapHeader(*(i32*)(*(u8**)(o+4)+4))[0x24]==0)sub_0801A150(o,((EAClock*)(o+0x1040))->date->hour,((EAClock*)(o+0x1040))->date->minute,0);
 {void *q=*(void**)(o+8);_call_via_r1(q,(*(void***)((u8*)q+0x14))[0xa4/4]);}
 if(SceneAudio_IsBackgroundMusicActive(*(void**)(o+0x1054))&&!func_0809C02C(*(u8**)(o+0x1038)+0x214c))SceneAudio_RefreshWorldBackgroundMusic(o);
 p=start;
}
