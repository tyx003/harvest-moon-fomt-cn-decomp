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
#undef EC

void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);
u16 *SceneContext_GetDisplayRegs(void*);
void *SceneContext_GetInput(void*);
void *SceneContext_GetResourceQueue(void*);
u8 *SceneContext_GetTaskQueue(void*);
void *SceneContext_GetEvents(void*);
i32 func_08050AC0(void*);
u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
void func_08050AE8(void*);
void func_08050B00(void*);
void func_08050B18(void*,void*);
i32 func_08050B7C(void*);
void func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
void func_08050BDC(void*,u16);
i32 func_080C7588(void*);
void func_080C364C(void*);
void func_080C2780(void*);
void func_080C75A0(u32*,void*,u8);
void SoundManager_PlaySongById(void*,i32);
void ScreenFade_StartTowardZero(void*,i16,i32,i32);
void ScreenFade_StartTowardFull(void*,i16,i32,i32);
void func_080D30CC(void*,void*,void*);
void func_0805E5A4(void*,i32);
#define W(o) (*(i32*)(p+(o)))
#define ROOT (*(void**)(p+0x51c))
static inline void mAttach(u8*t,u8**slot){void *a=*(void**)(t+8);void *b=*slot;func_080D30CC(t,b,*(void**)((u8*)a+16));}
#define CLEAR {u8 z0=0;u8 *c=p+0x904;i32 n=24;do{c[0]=z0;c[1]=z0;c+=4;n--;}while(n>=0);}
#define CELL(n) {u32 c1,c2;func_080C75A0(&c1,p,n);{u8 v=c1+8;p[0x97D]=v;}func_080C75A0(&c2,p,n);{u8 v=(c2>>8)+24;p[0x97E]=v;}}
#define HIDE {u8 **slot=(u8**)(p+0x544);u8 *q=*slot;i32 busy=*(i32*)q;if(((-busy)|busy)>=0){{i32 k=0x889;ScreenFade_StartTowardFull(q+12,k,1,1);}mAttach(SceneContext_GetTaskQueue(p),slot);}{i32 x=*(i32*)*slot;bz=-x;bz|=x;}}
#define SHOW(TAIL) {u8 **slot=(u8**)(p+0x544);{u8 *q=*slot;i32 k=0x889;ScreenFade_StartTowardZero(q+12,k,1,1);}mAttach(SceneContext_GetTaskQueue(p),slot);TAIL}
#define WAIT1 if((u32)bz>>31){do{SceneContext_UpdateFrame(p);{i32 x=**(i32**)(p+0x544);bz=-x;bz|=x;}}while((u32)bz>>31);}
static inline i32 BusyV(u8*p){return **(i32**)(p+0x544);}
#define WAIT2(L) if((u32)bz>>31){L: do{SceneContext_UpdateFrame(p);func_080C2780(p);{i32 x=**(i32**)(p+0x544);bz=-x;bz|=x;}}while(0);if((u32)bz>>31)goto L;}
#define WAIT3(L) {i32 x=*(i32*)*slot;i32 b2=-x;b2|=x;if((u32)b2>>31){L: do{SceneContext_UpdateFrame(p);func_080C2780(p);{i32 x=**(i32**)(p+0x544);b2=-x;b2|=x;}}while(0);if((u32)b2>>31)goto L;}}
#define FADE(N,S) HIDE next=N; WAIT2(wa##S) SHOW(p[0x8B4]=120;p[0x8B5]=81;WAIT3(wb##S))
#define MUS(o,id) SoundManager_PlaySongById(p+(o),id)
#define NX next=timer+1
#define MOVEZ(o,op,val,BODY) {u8 t;u32 z;if(op==1)t=++p[o];else{u8 *a=p+o;u32 d=*a-1;z=0;*a=d;t=d;}NX;if(t==val){W(0x8BC)=z;BODY}}
#define MOVE(o,op,val,BODY) {u8 t;if(op==1)t=++p[o];else t=--p[o];NX;if(t==val){BODY}}
typedef struct{u8 pad[16];i16 v;}AnimP;
static inline void SetH(u8*q,i32 x){*(i16*)(q+16)=x;}
static inline void SetH2(AnimP*q,i32 x){q->v=x;}
void func_080C3738(u8 *p){
u16 temp;
i32 state,timer,wait,f3a,f3b,f4a,f4b,f5a,f5b;
i32 next,old,bz;u8 *f;
state=0;timer=0;wait=0;f3a=0;f3b=0;f4a=0;f4b=0;f5a=0;f5b=0;
CLEAR
{u16 *r=SceneContext_GetDisplayRegs(p);u16 *t=&temp;*t=0x1740;*r=*t;}
{void *m,*a,*b,*c,*d,*e;m=ROOT;a=SceneContext_GetInput(p);b=SceneContext_GetResourceQueue(p);c=SceneContext_GetDisplayRegs(p);d=SceneContext_GetTaskQueue(p);e=SceneContext_GetEvents(p);f=p+0x814;func_08050AC8(m,a,b,c,d,e,f);}
{void *m=ROOT;func_08050BDC(m,func_080C7588(p));}
while(W(0x89C)==0){
SceneContext_UpdateFrame(p);
SceneContext_InputUpdateKeys(p);
{void **root=(void**)(p+0x51c);old=func_08050AC0(*root);
{void *m,*a,*b,*c,*d,*e;u32 v;m=*root;a=SceneContext_GetInput(p);b=SceneContext_GetResourceQueue(p);c=SceneContext_GetDisplayRegs(p);d=SceneContext_GetTaskQueue(p);e=SceneContext_GetEvents(p);f=p+0x814;v=func_08050AC8(m,a,b,c,d,e,f);
switch(v){
case 0:
 if(state==8){W(0x89C)=1;}
 else if(state==5){
  f5a=1;
  if(f5b!=0){
   func_08050AE8(ROOT);
   state=6;timer=0;
   func_080C364C(p);
   CLEAR
   HIDE WAIT1 SHOW(;)
  }
 }
 else if(state==4){f4a=1;if(f4b!=0){func_08050AE8(ROOT);state=5;timer=0;}}
 else if(state==3){f3a=1;if(f3b!=0){func_08050AE8(ROOT);state=4;timer=0;}}
 else{func_08050AE8(ROOT);if(state!=0&&state!=6)state++;}
 break;
case 3:
 switch(old){
 default:func_08050B00(ROOT);break;
 case 1:
  switch(state){
  case 0:func_08050BBC(ROOT,(void*)0x08107B1C,(void*)0x08107B30,(void*)0x08107B38,0,0,0);break;
  case 2:func_08050B18(ROOT,(void*)0x08107B40);break;
  case 3:func_08050B18(ROOT,(void*)0x08107B6C);break;
  case 4:func_08050B18(ROOT,(void*)0x08107BD8);break;
  case 5:func_08050B18(ROOT,(void*)0x08107C70);break;
  case 6:func_08050BBC(ROOT,(void*)0x08107CF4,(void*)0x08107D04,(void*)0x08107D10,0,0,0);break;
  case 8:func_08050B18(ROOT,(void*)0x08107D1C);break;
  }
  break;
 case 4:case 5:break;
 case 6:
  switch(func_08050B7C(ROOT)){
  case 1:if(state==0)state=1;else if(state==6)state=7;break;
  case 2:if(state==0)state=7;else if(state==6){state=1;timer=0;f3a=0;f3b=0;f4a=0;f4b=0;f5a=0;f5b=0;}break;
  }
  break;
 }
 break;
case 1:case 2:case 4:case 5:case 6:break;
}
}}
switch(state){
case 3:
 if(f3a!=0){
  if(timer==0){p[0x8C5]=1;MUS(0x818,190);CELL(1)next=1;}
  else if(timer==20){p[0x908]=1;next=21;}
  else if(timer==30){p[0x8C5]=1;CELL(23)MUS(0x818,190);next=31;}
  else if(timer==50){p[0x960]=1;next=51;}
  else if(timer==60){p[0x8C5]=0;p[0x908]=0;p[0x960]=0;FADE(61,3)}
  else{
   {i32 one;do{one=1;}while(0);next=timer+one;}
   if(timer>60){
    switch(W(0x8BC)){
    case 0:W(0x8C0)=2;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;MUS(0x818,190);CELL(1)NX;break;
    case 2:W(0x8BC)=5;p[0x8C4]=1;NX;break;
    case 3:W(0x8C0)=6;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;MUS(0x818,190);CELL(23)NX;break;
    case 4:MOVEZ(0x8B4,0,0x68,p[0x8C4]=1;)break;
    case 5:MOVE(0x8B4,1,0x88,W(0x8BC)=7;p[0x8C4]=1;)break;
    case 6:MOVE(0x8B5,0,0x31,W(0x8BC)=4;p[0x8C4]=1;)break;
    case 7:MOVE(0x8B5,1,0x71,W(0x8BC)=3;p[0x8C4]=1;)break;
    case 8:
     wait++;
     if(wait==20){i32 k=W(0x8C0);if(k==6){p[0x960]=1;NX;}else{NX;if(k==2)p[0x908]=1;}}
     else{NX;if(wait==60){i32 k;wait=0;p[0x8C5]=wait;W(0x8BC)=W(0x8C0);p[0x8C4]=1;p[0x8B5]+=10;
      if((k=W(0x8C0))==2){f3b=1;p[0x908]=wait;p[0x960]=wait;W(0x8BC)=k;p[0x8C4]=f3b;p[0x8B4]=120;p[0x8B5]=152;}}}
     break;
    }
   }
  }
  timer=next;
 }
 break;
case 4:
 if(f4a!=0){
  if(timer==0){p[0x8C5]=1;CELL(3)MUS(0x818,190);next=1;}
  else if(timer==20){p[0x910]=1;next=21;}
  else if(timer==30){p[0x8C5]=1;CELL(20)MUS(0x818,190);next=31;}
  else if(timer==50){p[0x954]=1;next=51;}
  else if(timer==60){p[0x8C5]=0;p[0x910]=0;p[0x954]=0;FADE(61,4)}
  else{
   {i32 one;do{one=1;}while(0);next=timer+one;}
   if(timer>60){
    switch(W(0x8BC)){
    case 0:W(0x8C0)=4;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;CELL(3)MUS(0x820,188);MUS(0x818,190);NX;break;
    case 2:W(0x8BC)=5;p[0x8C4]=1;NX;break;
    case 3:W(0x8C0)=2;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;CELL(20)MUS(0x820,188);MUS(0x818,190);NX;break;
    case 4:MOVE(0x8B4,0,0x58,W(0x8BC)=7;p[0x8C4]=1;)break;
    case 5:MOVE(0x8B4,1,0x88,W(0x8BC)=6;p[0x8C4]=1;)break;
    case 6:MOVEZ(0x8B5,0,0x31,p[0x8C4]=1;)break;
    case 7:MOVE(0x8B5,1,0x71,W(0x8BC)=3;p[0x8C4]=1;)break;
    case 8:
     wait++;
     if(wait==20){i32 k=W(0x8C0);if(k==4){p[0x910]=1;NX;}else{NX;if(k==2)p[0x954]=1;}}
     else if(wait==50){i32 k;MUS(0x820,108);k=W(0x8C0);if(k==4){p[0x911]=1;NX;}else{NX;if(k==2)p[0x955]=1;}}
     else{NX;if(wait==60){i32 k;wait=0;p[0x8C5]=wait;W(0x8BC)=W(0x8C0);p[0x8C4]=1;p[0x8B5]+=10;
      if((k=W(0x8C0))==2){f4b=1;p[0x910]=wait;p[0x954]=wait;p[0x911]=wait;p[0x955]=wait;W(0x8BC)=k;p[0x8C4]=f4b;p[0x8B4]=120;p[0x8B5]=152;}}}
     break;
    }
   }
  }
  timer=next;
 }
 break;
case 5:
 if(f5a!=0){
  if(timer==0){p[0x8C5]=1;MUS(0x818,190);CELL(5)next=1;}
  else if(timer==20){p[0x918]=1;next=21;}
  else if(timer==30){p[0x8C5]=1;MUS(0x818,190);CELL(23)next=31;}
  else if(timer==50){p[0x960]=1;next=51;}
  else if(timer==60){p[0x8C5]=1;MUS(0x818,190);CELL(13)next=61;}
  else if(timer==80){p[0x938]=1;next=81;}
  else if(timer==90){p[0x8C5]=0;p[0x918]=0;p[0x938]=0;p[0x960]=0;FADE(91,5)}
  else{
   {i32 one;do{one=1;}while(0);next=timer+one;}
   if(timer>90){
    switch(W(0x8BC)){
    case 1:W(0x8C0)=6;W(0x8BC)=9;p[0x8C4]=1;MUS(0x820,199);NX;break;
    case 2:W(0x8BC)=6;p[0x8C4]=1;NX;break;
    case 4:MOVE(0x8B4,0,0x58,W(0x8C0)=7;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;CELL(5)MUS(0x820,188);MUS(0x818,190);)break;
    case 5:{u8 t;t=++p[0x8B4];
     if(t==0x68){W(0x8C0)=W(0x8BC);W(0x8BC)=9;MUS(0x820,199);p[0x8C4]=1;NX;}
     else{NX;if(t==0x88){W(0x8C0)=1;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;CELL(23)MUS(0x820,188);MUS(0x818,190);}}}
     break;
    case 6:{u8 t;t=--p[0x8B5];
     if(t==0x41){W(0x8BC)=4;p[0x8C4]=1;NX;}
     else{NX;if(t==0x51){W(0x8C0)=2;W(0x8BC)=8;p[0x8C4]=1;p[0x8B5]-=10;p[0x8C5]=1;CELL(13)MUS(0x820,188);MUS(0x818,190);}}}
     break;
    case 7:MOVE(0x8B5,1,0x71,W(0x8BC)=5;p[0x8C4]=1;)break;
    case 8:
     wait++;
     if(wait==20){i32 k=p[0x8B5]+10;if(k==0x41){p[0x918]=1;NX;}else if(k==0x51){p[0x938]=1;NX;}else{NX;if(k==0x71)p[0x960]=1;}}
     else if(wait==50){i32 k=p[0x8B5];NX;if(k==0x37){p[0x919]=1;MUS(0x820,108);}}
     else{NX;if(wait==60){u8 t;wait=0;p[0x8C5]=wait;W(0x8BC)=W(0x8C0);p[0x8C4]=1;t=(p[0x8B5]+=10);
      if(t==0x51){f5b=1;p[0x918]=wait;p[0x938]=wait;p[0x960]=wait;p[0x939]=wait;W(0x8BC)=2;p[0x8C4]=f5b;p[0x8B4]=120;p[0x8B5]=152;}}}
     break;
    case 0:case 3:break;
    case 9:
     wait++;NX;
     if(wait==60){W(0x8BC)=W(0x8C0);{u8 *q=p+0x8C4;u32 one=1;*q=one;}wait=0;{void **sl=(void**)(p+0x728);((AnimP*)*sl)->v=0x100;func_0805E5A4(*sl,6);}}
     break;
    }
   }
  }
  timer=next;
 }
 break;
}
func_080C2780(p);
}
}
