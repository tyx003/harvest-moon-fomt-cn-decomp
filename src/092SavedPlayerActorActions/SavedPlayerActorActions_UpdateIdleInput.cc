/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_UpdateIdleInput func_0802E994
#define PlayerActor_IsTerrainBlocked func_0802AC38
#define PlayerSpriteController_AddFootprint func_0802B200
#define PlayerActor_RecordPedometerStep func_0802AB14
#define SavedPlayerActorActions_PrepareSelectedToolAction func_0802C718
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
extern "C" void *func_080D314C(void *, const void *, unsigned long);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern "C" i32 func_0800F1E4(void *);
extern "C" i32 func_0800F340(void *);
extern "C" void func_0800F370(void *);
extern "C" i32 PlayerActor_IsTerrainBlocked(void *);
extern "C" i32 SoundManager_Unresolved_08008CD8(void *);
extern "C" void SoundManager_PlaySongById(void *,i32);
static inline void *func_080D30C8(void *p,void *cb) {return ((void *(*)(void *))cb)(p);}
static inline void *func_080D30CC(void *p,void *a,void *cb) {return ((void *(*)(void *,void *))cb)(p,a);}
struct __attribute__((packed,aligned(2))) S9Position { u16 map:10;i16 x:16;i16 y:16; };
extern "C" S9Position func_0801FC28(const void *);
extern "C" void PlayerSpriteController_AddFootprint(void *);
extern "C" i32 GameDate_GetEffectiveSeason(void *);
extern "C" void PlayerActor_RecordPedometerStep(void *);
extern "C" void SavedPlayerActorActions_PrepareSelectedToolAction(void *);
extern "C" void func_08031F2C(void *,i32);

extern "C" u8 D_080F09DE[];
static inline u8 PendingOf(u8 *p){return p[0xc3];}
static inline void S9LaunchP(i32*p,i32 vx,i32 vy,i32 vz){p[1]=vx;p[2]=vy;p[5]=vz;}
extern "C" i32 func_0800F170(void *);
typedef struct { i8 b:1; } Bit0;
typedef struct { u32 low:4, b4:1, b5:1, b6:1, b7:1, b8:1, high:23; } HeldBits;
#define W(p,o) (*(void **)((u8 *)(p)+(o)))
#define I(p,o) (*(i32 *)((u8 *)(p)+(o)))
#define H(p,o) (*(u16 *)((u8 *)(p)+(o)))
#define B(p,o) (*((u8 *)(p)+(o)))
static inline void *getSound(void *p) {
 void **a,**e; void *q;
 q=func_080D30C8(W(p,0),W(W(W(p,0),0),0x14c));
 a=(void **)W(q,0); e=(void **)W(q,4);
 while(a!=e) { if(!(u8)SoundManager_Unresolved_08008CD8(*a)) return *a; a++; }
 return e[-1];
}
static inline void *findSound(void **a,void **e){ while(a!=e) { if(!(u8)SoundManager_Unresolved_08008CD8(*a)) return *a; a++; } return e[-1]; }
extern "C" void SavedPlayerActorActions_UpdateIdleInput(u8 *p,void *input) {
 u8 table[4]; u32 pressed,held;
 void *item; u16 *timer;u8 *state; void **scan, **scanEnd; void *sound; u8 *motion, *duration, *tail; u8 old,dir,x,y,n; u32 pending; u8 one; u8 hb; u32 zero; i32 k,flag; u32 i; void *q; void *root; void *cb;
 tail=p+0xc0; zero=0; *tail=zero; tail-=0x46; *tail=zero;
 pending=PendingOf(p);
 if(pending) { B(p,0x3c)=PendingOf(p); H(p,0xa6)=zero; B(p,0xc3)=zero; func_080D30C8(p,W(W(p,0x14),0x6c)); return; }
 if((u8)PlayerActor_IsTerrainBlocked(p)) { B(p,0x3c)=0x35; H(p,0xa6)=0; return; }
 do{item=(u8 *)W(p,0x38)+0x54;}while(0);
 if(!(u8)func_0800F170(item) && func_0800F1E4(item)==5) {
 k=func_0800F340(item);
 switch(k) {
 case 0x15f:
 {void *qs=func_080D30C8(W(p,0),W(W(W(p,0),0),0x14c));
 scan=(void **)W(qs,0); scanEnd=(void **)W(qs,4);}
 input=p+0x3c; timer=(u16 *)(p+0xa6); motion=p+0x88; duration=p+0x3d;
 while(scan!=scanEnd){ if(!(u8)SoundManager_Unresolved_08008CD8(*scan)){ sound=*scan; goto found;} scan++; } sound=scanEnd[-1]; found:
 SoundManager_PlaySongById(sound,0xb6); func_0800F370((u8 *)W(p,0x38)+0x54);
 S9LaunchP((i32*)motion,-0x80000,0,0x110000);
 *(u8 *)input=0x2f; *timer=0; *duration=0x78; return;
 case 0xb:case 0x62:case 0x6b:case 0xf7:case 0x155:case 0x180:case 0x18c:case 0x191:case 0x1a6:
 {u8 *s=p+0x3c; u32 z=0; *s=0x38; H(p,0xa6)=z; B(p,0x3d)=30; func_0800F370((u8 *)W(p,0x38)+0x54); return;}
 case 0xd6:case 0x122:case 0x167:case 0x1cd:
 {u8 *s=p+0x3c; u32 z=0; *s=0x39; H(p,0xa6)=z; B(p,0x3d)=30; func_0800F370((u8 *)W(p,0x38)+0x54); return;}

 }
 }
 goto normal;
 action: B(p,0x3c)=n; H(p,0xa6)=0; B(p,0x3d)=30; func_0800F370((u8 *)W(p,0x38)+0x54); return;
 normal:
 if(B(p,0x3e)==0 && (u8)func_0800F170(item)) {
 {u16 t=H(p,0xa6); u32 lim=600; timer=(u16 *)(p+0xa6); if(t>lim) { B(p,0x3c)=0x17; *timer=0; return; }
 ++*timer;}
 } else { H(p,0xa6)=0; timer=(u16 *)(p+0xa6); }
 n=B(p,0x3e);
 switch(n) {case 0: B(p,0xc4)=0;break;case 1:case 2: B(p,0xc4)++;break;}
 held=0; pressed=0;
 if(input) { held=H(input,0); pressed=H(input,4); }
 B(p,0x3e)=0;
 if(B(&pressed,0)&1) { B(p,0x3c)=1; *timer=0; }
 else if(B(&pressed,0)&2) { B(p,0x3c)=2; *timer=0; if((u8)func_0800F170((u8 *)W(p,0x38)+0x54)) SavedPlayerActorActions_PrepareSelectedToolAction(p); }
 else if(B(&pressed,1)&2) { B(p,0x3c)=3; *timer=0; }
 else if(({u32 t1=((HeldBits *)&held)->b6 | ((HeldBits *)&held)->b7; u32 t2=((HeldBits *)&held)->b5 | t1; u32 t3=((HeldBits *)&held)->b4 | t2; ((HeldBits *)&held)->b8 | t3;})) {
 dir=B(p,0x20); old=dir;
 if(B(&held,0)&0x20) dir=2;
 else if(B(&held,0)&0x10) dir=3;
 else if(B(&held,0)&0x40) dir=1;
 else if(B(&held,0)&0x80) dir=0;
 if(dir!=old) { B(p,0xb3)=0; for(i=0x2b;i<=0x45;i++) {q=func_080D30CC(W(p,0),(void *)i,W(W(W(p,0),0),0x40)); if(q) func_080D30C8(q,W(W(q,0x14),0x40));}}
 if(B(p,0x20)!=dir) func_08031F2C(p,dir);
 switch(B(p,0x20)) {
 default:case 2:do{do{x=255;}while(0);}while(0);y=0;break;
 case 3:do{do{x=1;}while(0);}while(0);y=0;break; case 1:do{do{x=0;}while(0);}while(0);y=255;break; case 0:do{do{x=0;}while(0);}while(0);y=1;break;
 }
 if(!(*((u8 *)W(p,0x34)+0x2210)<<31)) { hb=B(&held,1); one=1+HZ(hb); if(!(one&hb)) goto slow; goto fast; } else { if(HZ(p)){B(p,0x3e)=x;} hb=B(&held,1); one=1+HZ(hb); if(one&hb) goto slow; }
 fast: {B(p,0x3e)=2;do{do{x*=2;}while(0);}while(0);y*=2;} goto fastdone; slow: B(p,0x3e)=one+HZ(hb); fastdone:;
 I(p,0x18)=(i8)x*65536; I(p,0x1c)=(i8)y*65536;
 }
 func_080D314C(table,D_080F09DE+1,3);
 n=table[B(p,0x3e)];
 if(n && B(p,0xc4)>=n) {
 B(p,0xc4)=0; root=W(p,0); cb=(u8 *)W(root,0)+0x120; S9Position pos=func_0801FC28(p);
 if((u8)(u32)func_080D30CC(root,&pos,W(cb,0))) {
 if(I(p,0x10)) PlayerSpriteController_AddFootprint(W(p,0x10));
 if(GameDate_GetEffectiveSeason((u8 *)W(p,0x34)+0x10)!=3) SoundManager_PlaySongById(getSound(p),0xd0);
 else SoundManager_PlaySongById(getSound(p),0xd1);
 } else SoundManager_PlaySongById(getSound(p),0xd0);
 }
 flag=0; if(H(p,0x24)==0) flag=1;
 if(flag) { if(B(p,0x3e)==1) {PlayerActor_RecordPedometerStep(p);return;} else if(B(p,0x3e)==2) {PlayerActor_RecordPedometerStep(p);PlayerActor_RecordPedometerStep(p);} }
}
