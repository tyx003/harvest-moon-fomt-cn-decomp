/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"

// Five-entry choreography and dialog workflow, complete reachable ROM control flow.
#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
namespace B0B {
extern "C" {
void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);
void*SceneContext_GetInput(void*);void*SceneContext_GetResourceQueue(void*);void*SceneContext_GetDisplayRegs(void*);void*SceneContext_GetTaskQueue(void*);void*SceneContext_GetEvents(void*);
void SoundManager_PlaySongById(void*,u32);
void ScreenFade_StartTowardZero(void*,u32,u32,bool);void ScreenFade_StartTowardFull(void*,u32,u32,bool);
i32 func_08050AC0(void*);u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050AE8(void*);void func_08050B00(void*);void func_08050B18(void*,const char*);void func_08050B64(void*);void func_08050B70(void*);
i32 func_08050B7C(void*);void func_08050BBC(void*,const char*,const char*,const char*,u32,u32,void*);void func_08050BDC(void*,u16);
void func_080AF24C(void*);void func_080B04E4(void*);void func_080B2F10(void*);void func_080B337C(void*);u16 func_080B3444(void*);u32 func_080D099C(void);
}
struct FiveWords{i32 value[5];};
struct Fade{u32 state;u8 pad[8];u8 part[4];};
static inline bool Busy(Fade*f){return f->state!=0;}
struct A848{u8 p[0x848];i32 v[5];};
struct A85C{u8 p[0x85C];i32 v[5];};
struct A870{u8 p[0x870];i32 v[5];};
struct A8E1{u8 p[0x8E1];u8 v[5];};
struct A91A{u8 p[0x91A];u8 v[5];};
struct A91F{u8 p[0x91F];u8 v[5];};
extern "C" const FiveWords D_081070CC,D_081070E0;
#define DialogStep(self) ({void**pd=(void**)(self+0x418);void*d=*pd;void*i=SceneContext_GetInput(self);void*s=SceneContext_GetResourceQueue(self);void*display=SceneContext_GetDisplayRegs(self);void*q=SceneContext_GetTaskQueue(self);void*e=SceneContext_GetEvents(self);u8*w=self+0x810;func_08050AC8(d,i,s,display,q,e,w);})
#define Enqueue(self) ({void*q=SceneContext_GetTaskQueue(self);((void(*)(void*,void*))F(F(q,u8*,8),u32,16))(q,F(self,void*,0x43C));})
static inline u32 RandN(u32 n){return (n*(u16)func_080D099C())>>16;}
static inline void Mark(u8*p,u32 v){*p=v;}
#define SET8(p,v) ({u8*_p=(p);u32 _z=((u32)self>>16)>>16;u32 _v=(v);*_p=_v;_z;})
static inline u32 Set8(u8*p,u32 v){u32 z=((u32)p>>16)>>16;*p=v;return z;}
struct BF{u8 p[0x929];u32 f:8;};
static inline void Sound(u8*self,u32 off,u32 song){SoundManager_PlaySongById(self+off,song);}
}
extern "C" void func_080B05FC(u8*self){
 using namespace B0B;

 i32 phase=0;i32 textTicks=0,timeline=0;
 i32 timers[5],counters[5];u8 touched[5];FiveWords delays,order;u16 disp;i32 index;
 for(index=0;index<=4;++index){counters[index]=0;touched[index]=0;}
 i32 started=0,pause=0;
 delays=D_081070CC;order=D_081070E0;
 i32 orderIndex=0,demonstrationDone=0,firstActive=0,secondActive=0,firstDone=0,secondDone=0;
 {u16*regs=(u16*)SceneContext_GetDisplayRegs(self);u16*pd=&disp;*regs=*pd=0x1740;}
 DialogStep(self);void*d=F(self,void*,0x418);u16 speed=func_080B3444(self);func_08050BDC(d,speed);
 while(F(self,u32,0x838)==0){
  SceneContext_UpdateFrame(self);SceneContext_InputUpdateKeys(self);i32 previous=func_08050AC0(F(self,void*,0x418));u32 dialog=DialogStep(self);
  switch(dialog){
  case 0:
   if(phase==8)F(self,u32,0x838)=1;
   else if(phase==4){firstActive=1;if(firstDone){func_08050AE8(F(self,void*,0x418));phase=5;timeline=0;for(index=0;index<=4;++index){((A848*)self)->v[index]=1;((A91A*)self)->v[index]=1;}}}
   else if(phase==5){secondActive=1;if(secondDone){func_080B04E4(self);func_08050AE8(F(self,void*,0x418));phase=6;timeline=0;
    Fade*fade=F(self,Fade*,0x43C);if(!Busy(fade)){{u32 snd=0x889;u8*pt=fade->part;ScreenFade_StartTowardFull(pt,snd,1,true);};Enqueue(self);}
    while(Busy(F(self,Fade*,0x43C))){SceneContext_UpdateFrame(self);func_080AF24C(self);}
    {Fade*f=F(self,Fade*,0x43C);u32 snd=0x889;ScreenFade_StartTowardZero(f->part,snd,1,true);};Enqueue(self);
   }}else{
    func_08050AE8(F(self,void*,0x418));if(phase!=0&&phase!=6){++phase;timeline=0;if(phase!=2&&phase!=8){for(index=0;index<=4;++index){((A848*)self)->v[index]=1;((A91A*)self)->v[index]=1;}}}
    if(phase==4){{u32 n=60;i32*tp=timers;for(index=4;index>=0;--index)*tp++=RandN(n)+120;}
     {i32 z=0;for(index=4;index>=0;--index)((A870*)self)->v[index]=z;}
     index=5;F(self,u32,0x844)=0;Mark(self+0x929,1);self[0x8E3]=0x70;F(self,i32,0x864)=0;F(self,i32,0x878)=0;
    }
   }break;
  case 3:
   switch(previous){default:func_08050B00(F(self,void*,0x418));break;case 1:switch(phase){
    case 0:func_08050BBC(F(self,void*,0x418),(const char*)0x081070F4,(const char*)0x08107108,(const char*)0x08107110,0,0,0);break;
    case 2:func_08050B18(F(self,void*,0x418),(const char*)0x08107118);break;
    case 3:func_08050B18(F(self,void*,0x418),(const char*)0x08107148);break;
    case 4:func_08050B18(F(self,void*,0x418),(const char*)0x08107200);break;
    case 5:func_08050B18(F(self,void*,0x418),(const char*)0x081072B4);break;
    case 6:func_08050BBC(F(self,void*,0x418),(const char*)0x081072E8,(const char*)0x081072F8,(const char*)0x08107304,0,0,0);break;
    case 8:func_08050B18(F(self,void*,0x418),(const char*)0x08107310);break;
   }break;case 6:switch(func_08050B7C(F(self,void*,0x418))){
    case 1:if(phase==0)phase=1;else if(phase==6)phase=7;break;
    case 2:if(phase==0)phase=7;else if(phase==6){phase=1;textTicks=0;timeline=0;for(index=0;index<=4;++index){counters[index]=0;touched[index]=0;}started=0;pause=0;orderIndex=0;firstActive=0;secondActive=0;firstDone=0;secondDone=0;demonstrationDone=0;}break;
   }break;case 4:case 5:break;}break;
  case 4:if(phase==3&&previous==5){++textTicks;if(!demonstrationDone&&textTicks==2)func_08050B64(F(self,void*,0x418));}break;
  case 5:case 6:break;
  }
  switch(phase){case 0:break;case 3:{
   if(timeline==0){F(self,u32,0x844)=phase;Mark(self+0x929,1);F(self,u32,0x850)=1;Mark(self+0x91C,1);Sound(self,0x814,0x6C);}
   else if(timeline==30){F(self,i32,0x864)=1;Mark(self+0x921,1);Sound(self,0x814,0xC7);}
   else if(timeline==60){F(self,i32,0x864)=0;F(self,u32,0x844)=0;Mark(self+0x929,1);F(self,u32,0x850)=1;((A91A*)self)->v[index]=1;}
   else if(timeline==90){F(self,i32,0x878)=1;F(self,u32,0x844)=phase;Mark(self+0x929,1);F(self,u32,0x850)=2;((A91A*)self)->v[index]=1;Sound(self,0x814,0x6C);}
   else if(timeline==120){F(self,i32,0x878)=0;F(self,i32,0x864)=2;Mark(self+0x921,1);F(self,u32,0x844)=0;Mark(self+0x929,1);F(self,u32,0x850)=1;((A91A*)self)->v[index]=1;Sound(self,0x81C,0xBC);}
   else if(timeline==150){F(self,i32,0x864)=0;}
   else if(timeline==180){F(self,u32,0x850)=2;((A91A*)self)->v[index]=1;F(self,i32,0x878)=1;}
   else if(timeline==210){F(self,i32,0x878)=2;F(self,u32,0x850)=4;Mark(self+0x91C,1);Sound(self,0x814,0xA6);}
   else if(timeline==240){F(self,u32,0x844)=phase;{u32 z=SET8(self+0x929,1);F(self,i32,0x878)=z;}F(self,u32,0x850)=phase;Mark(self+0x91C,1);Sound(self,0x814,0x6C);}
   else if(timeline==270){F(self,u32,0x844)=0;Mark(self+0x929,1);F(self,u32,0x850)=1;Mark(self+0x91C,1);F(self,i32,0x864)=2;Mark(self+0x921,1);Sound(self,0x81C,0xBC);}
   else if(timeline==300){F(self,i32,0x864)=0;func_08050B70(F(self,void*,0x418));timeline=-1;demonstrationDone=1;}
   if(F(self,u32,0x850)==4)++self[0x8E3];else if(F(self,u32,0x850)==3)--self[0x8E3];++timeline;
  }break;case 4:if(firstActive){
   for(index=0;index<=4;++index){switch(((A848*)self)->v[index]){
    case 1:if(++counters[index]==(timers[index]>>1)){((A848*)self)->v[index]=2;((A91A*)self)->v[index]=1;counters[index]=0;((A870*)self)->v[index]=1;}break;
    case 2:if(++counters[index]==(timers[index]>>1)){((A848*)self)->v[index]=4;((A91A*)self)->v[index]=1;counters[index]=0;((A870*)self)->v[index]=2;Sound(self,0x814,0xA6);}break;
    case 5:if(touched[index]&&++counters[index]==120){counters[index]=0;((A848*)self)->v[index]=3;((A91A*)self)->v[index]=1;}break;
    case 3:if(--((A8E1*)self)->v[index]==0x70){((A848*)self)->v[index]=0;((A91A*)self)->v[index]=1;((A85C*)self)->v[index]=2;((A91F*)self)->v[index]=1;Sound(self,0x81C,0xBC);}break;
    case 4:if(++((A8E1*)self)->v[index]==0xA8){((A848*)self)->v[index]=5;((A91A*)self)->v[index]=1;((A85C*)self)->v[index]=1;((A91F*)self)->v[index]=1;Sound(self,0x814,0xC7);}break;
   }}
   if(!started){for(index=0;index<=4&&((A848*)self)->v[index]==5;++index){}if(index==5){started=1;F(self,u32,0x844)=1;Mark(self+0x929,1);}}
   else{i32 action=F(self,i32,0x844);switch(action){
    case 0:break;case 1:{u32 z=Set8(self+0x8E0,self[0x8E0]-2);func_080B2F10(self);if(F(self,i32,0x884)==0){F(self,u32,0x844)=3;self[0x929]=action;F(self,i32,0x870)=z;touched[0]=action;Sound(self,0x814,0x6C);}else if(F(self,i32,0x884)==2){F(self,u32,0x844)=z;self[0x929]=action;}break;}
    case 2:{u32 z=Set8(self+0x8E0,self[0x8E0]+2);func_080B2F10(self);if(F(self,i32,0x884)!=0&&F(self,i32,0x884)!=5){F(self,u32,0x844)=3;Mark(self+0x929,1);i32 slot=F(self,i32,0x884);((A870*)self)->v[slot]=z;touched[slot]=1;Sound(self,0x814,0x6C);}break;}
    case 3:if(++pause>30){if(F(self,i32,0x884)!=4)F(self,u32,0x844)=2;else F(self,u32,0x844)=1;Mark(self+0x929,1);pause=0;}break;
   }}
   firstDone=1;for(index=0;index<=4;++index){if(((A848*)self)->v[index]!=0){firstDone=0;break;}}
  }break;case 5:if(secondActive){
   if(timeline==0){timeline=1;timers[0]=120;timers[1]=210;timers[2]=180;timers[3]=210;timers[4]=60;F(self,i32,0x884)=4;{u32 z=SET8(self+0x8E0,0xA8);F(self,u32,0x844)=z;}Mark(self+0x929,1);pause=0;{u8*t=touched;u8*p=t+4+(((u32)self>>16)>>16);do *p=0;while((i32)--p>=(i32)t);}}
   for(index=0;index<=4;++index){switch(((A848*)self)->v[index]){
    case 1:if(++counters[index]==timers[index]){counters[index]=0;((A848*)self)->v[index]=2;((A91A*)self)->v[index]=1;((A870*)self)->v[index]=1;}break;
    case 2:if(++counters[index]==delays.value[index]){counters[index]=0;((A848*)self)->v[index]=4;((A91A*)self)->v[index]=1;((A870*)self)->v[index]=2;Sound(self,0x814,0xA6);}if(touched[index]){((A848*)self)->v[index]=0;((A91A*)self)->v[index]=1;((A85C*)self)->v[index]=2;((A91F*)self)->v[index]=1;Sound(self,0x81C,0xBC);}break;
    case 4:if(++((A8E1*)self)->v[index]==0xA8){((A848*)self)->v[index]=5;((A91A*)self)->v[index]=1;((A85C*)self)->v[index]=1;((A91F*)self)->v[index]=1;Sound(self,0x814,0xC7);}if(touched[index]){((A848*)self)->v[index]=3;((A91A*)self)->v[index]=1;}break;
    case 3:if(--((A8E1*)self)->v[index]==0x70){((A848*)self)->v[index]=0;((A91A*)self)->v[index]=1;((A85C*)self)->v[index]=2;((A91F*)self)->v[index]=1;Sound(self,0x81C,0xBC);}break;
    case 5:if(touched[index]){((A848*)self)->v[index]=3;((A91A*)self)->v[index]=1;}break;
   }}
   i32 action=F(self,i32,0x844);switch(action){
   case 0:{i32 slot=order.value[orderIndex];if(((A848*)self)->v[slot]>1){F(self,u32,0x844)=3;Mark(self+0x929,1);touched[slot]=1;((A870*)self)->v[order.value[orderIndex]]=action;Sound(self,0x814,0x6C);}break;}
   case 1:{u32 z=Set8(self+0x8E0,self[0x8E0]-2);func_080B2F10(self+(((u32)self>>16)>>16));if(F(self,i32,0x884)==order.value[orderIndex]){F(self,u32,0x844)=z;self[0x929]=action;}break;}
   case 2:{u32 z=Set8(self+0x8E0,self[0x8E0]+2);func_080B2F10(self);if(F(self,i32,0x884)==order.value[orderIndex]){F(self,u32,0x844)=z;Mark(self+0x929,1);}break;}
   case 3:if(++pause==30){pause=0;if(orderIndex==0||orderIndex==2)F(self,u32,0x844)=1;else if(orderIndex==1||orderIndex==3)F(self,u32,0x844)=2;Mark(self+0x929,1);++orderIndex;}break;
   }
   secondDone=1;for(index=0;index<=4;++index){if(((A848*)self)->v[index]!=0){secondDone=0;break;}}
  }break;}
  func_080B337C(self);func_080AF24C(self);
 }
}
