/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
/* ABI: func_0800B3F0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800B3F0();
/* ABI: func_0800B588 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800B588();
/* ABI: func_0800C540 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800C540();
/* ABI: func_0800C5A4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800C5A4();
/* ABI: func_0800CE44 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800CE44();
/* ABI: func_0800CEE0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800CEE0();
/* ABI: func_0800CEE8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800CEE8();
/* ABI: func_0800DB0C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DB0C();
/* ABI: func_0800DB10 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DB10();
/* ABI: func_0800DBC0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DBC0();
/* ABI: func_0800DBF0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DBF0();
/* ABI: func_0800DC14 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DC14();
/* ABI: func_0800DF34 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF34();
/* ABI: func_0800EB14 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800EB14();
/* ABI: func_0800EF94 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800EF94();
/* ABI: func_0800EFCC is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800EFCC();
/* ABI: func_0800F0C8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F0C8();
/* ABI: func_0800F1E4 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F1E4();
/* ABI: func_0800F238 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F238();
/* ABI: func_0800F370 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0800F370();
/* ABI: func_0800F6F4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F6F4();
/* ABI: func_0800F970 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800F970();
/* ABI: func_0800FEA8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800FEA8();
/* ABI: func_08050BDC is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08050BDC();
/* ABI: func_08050BE8 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08050BE8();
/* ABI: func_080C7FC4 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_080C7FC4();
/* ABI: func_080088D4's C definition returns u16, but the original callers used
   implicit int ABI without truncating r0; keep i32 to preserve codegen. */
i32 SceneContext_InputGetNewKeys(void *);
void ScreenFade_StartTowardFull(void *, i16, i32, i32);
void * func_08050B7C(void *);
void ScreenFade_StartTowardZero(void *, i16, i32, i32);
void * ScreenFade_StateConstruct(void *, void *);
void func_0809E858(void *, i32, i32);
void func_08050B98(void *, i32, i32, i32, i32, i32, i32, i32);
void func_080C7F74(void *);
i32 func_0809A6F8(void *, u32);
void func_080C8A2C(void *, u32);
void func_08082614(void *, i32, u32);
void func_080CA3B0(i32, i32);
void SceneContext_InputUpdateKeys(void *);
void SceneContext_UpdateFrame(void *);
void func_0808278C(i32, i32);
void func_08082204(void *);
i32 func_080827EC(void *, i32);
void SceneContext_SetDisplayFlagAndWait(void *);
void func_080C90D0(void *);
#undef EC
typedef struct { u32 f0 : 10; u32 f1 : 6; u32 f2 : 10; u32 f3 : 6; u32 f4 : 10; u32 f5 : 6; } AnimDesc0809;
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 count; u32 values[40]; } MenuList;
typedef struct { u32 a,b,c; i32 type,value; } MenuEntry;
typedef struct { u32 a,b; void *vt; u32 payload; } MenuHandle;
extern MenuEntry D_080FE6A0[];
extern u8 D_080FE9E4[],D_080FEA18[],D_080FEA34[],D_080FEA5C[],D_080FEA78[],D_080FEA94[],D_080FEAB4[],D_080FEB6C[],D_080FEBB0[],D_080FEBE4[],D_080FEC2C[],D_080FEB30[],D_080E4FC0[],D_080FE9E4[],D_080FEA18[],D_080FEA34[],D_080FEA5C[],D_080FEA78[],D_080FEA94[],D_080FEAB4[],D_080FEB30[],D_080FEB48[],D_080FEB58[],D_080FEB6C[],D_080FEBB0[],D_080FEBE4[],D_080FEC2C[];
void *func_080005D4(u32);
u8 *SceneContext_GetDisplayRegs(void *);
u8 *SceneContext_GetTaskQueue(void *);
void *func_0800FDF8(void *,u32);
void *func_0800FCBC(void *,u32);
void *func_0800EB0C(void *,u32);
u32 func_0800F5D8(void *);
void func_080D314C(void *,void *,u32);
void func_080D31B0(void *,void *,u32);
static inline void copyEntry82(MenuEntry *dst, MenuEntry *src) { *dst=*src; }
static inline void append82(u32 value,MenuList *m) {
 u32 *p;
 if(m->count<=39) { p=m->values+m->count; if(p) *p=value; m->count++; }
}
static inline void remove82(MenuList *m0,u32 index) {
 u32 *p,*end,*src; MenuList *m;
 p=m0->values+index; m=m0;
 if(m->count) { end=m->values+m->count; src=p+1;
 if(src!=end) { if(end!=src) func_080D31B0(p,src,(u8*)end-(u8*)src); }
 m->count--; }
}
#define W82(p,n) (*(u32 *)((u8 *)(p)+(n)))
#define B82(p) ((u8 *)W82(p,8))
#define STATE82 W82(o,0x6A4)
#define ID82 W82(o,0x10)
#define ITEM82 W82(o,0x2A8+4*ID82)
#define MSG82(a) func_080CA3B0((i32)o,(i32)MSG82_##a)
#define MSG82_11C D_080FE9E4
#define MSG82_158 D_080FEA18
#define MSG82_184 D_080FEA34
#define MSG82_1A8 D_080FEA5C
#define MSG82_1C4 D_080FEA78
#define MSG82_1EC D_080FEA94
#define MSG82_1FC D_080FEAB4
#define MSG82_254 D_080FEB30
#define MSG82_294 D_080FEB6C
#define MSG82_2C4 D_080FEBB0
#define MSG82_2F0 D_080FEBE4
#define MSG82_340 D_080FEC2C
#define SHOW82(a) func_08050BDC(o+0x348,a)
#define TYPE82(x,v) ((x=(u8)func_0800F238(B82(o)+0x1C2C)),func_0800DF34(&x)==v)
#define TYPEB82(x,v) ((x=(u8)func_0800F0C8(func_0800FCBC(B82(o)+0x1C38,i))),func_0800DF34(&x)==v)
static inline void set63(u16 *s,u8 *regs){*s=63;*(u16 *)(regs+0x50)=63;}
static inline u32 eq82b(u32 a,u8 *o){u32 r=0;if(a==W82(o,0x48DC)) r=1;return r;}
static inline void fin82(u8 *p,u32 z,u8 one,u8 *o){*p=one;ID82=z;}
static inline u32 eq82(u32 a,u32 b){return a==b;}
static inline void setdesc(AnimDesc0809 *d,u16 a,u16 b,u16 c,u16 e,u16 f){d->f0=a;d->f1=b;d->f2=c;d->f3=e;d->f4=f;}
#define owncall82(OB,OW) do{void *ob_=(OB);void **vt;vt=*(void***)((u8*)ob_+8);((void(*)(void*,void*))vt[4])(ob_,OW);}while(0)
#define BUSY82(h) ((i32)(-(h)->a|(h)->a)<0)
i32 func_08082864(u8 *o) {
 struct { MenuEntry entry; u16 stackItem; MenuHandle *h; u32 emptyRecord; u8 animation[8]; AnimDesc0809 descriptor; u8 t0,t1,t2,t3,t4,t5,t6,t7,t8,t9,t10,t11,t12,t13; } local;
 u32 done,i,k,v;
 i32 a,b,flag;
 u8 *p,*q;
 MenuList *m;
 MenuHandle *h;
 u16 *si;
 SceneContext_SetDisplayFlagAndWait(o);
 func_080C7FC4(o);
 append82(0,(MenuList *)(o+0x2A4));
 if((u8)func_080827EC(o,0x46)) append82(1,(MenuList *)(o+0x2A4));
 if((u8)func_080827EC(o,0x47)) append82(2,(MenuList *)(o+0x2A4));
 if((u8)func_080827EC(o,0x48)) append82(3,(MenuList *)(o+0x2A4));
 if(func_0800C540(B82(o)+0x410) && !(u8)func_0800C5A4(B82(o)+0x410)) append82(4,(MenuList *)(o+0x2A4));
 if(func_0800CE44(B82(o)+0x5F0)) {
 if(!(u8)func_0800CEE0(B82(o)+0x5F0)) append82(5,(MenuList *)(o+0x2A4));
 if(!(u8)func_0800CEE8(B82(o)+0x5F0)) append82(6,(MenuList *)(o+0x2A4));
 }
 append82(7,(MenuList *)(o+0x2A4));
 append82(8,(MenuList *)(o+0x2A4));
 append82(9,(MenuList *)(o+0x2A4));
 append82(10,(MenuList *)(o+0x2A4));
 func_08082204(o);
 func_0808278C((i32)o,ITEM82);
 { u8 *d=SceneContext_GetDisplayRegs(o); set63(&local.stackItem,d);}
 h=func_080005D4(16);
 { u8 *d=SceneContext_GetDisplayRegs(o);
 h->a=0;h->b=0;h->vt=D_080E4FC0;
 ScreenFade_StateConstruct(&h->payload,d);}
 local.h=h;
 ScreenFade_StartTowardZero(&h->payload,0x889,1,1);
 owncall82(SceneContext_GetTaskQueue(o),local.h);
 done=0;
 
 for(;;){
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 if(BUSY82(local.h)) goto tick;
 if(done) { ((void (*)(void *,i32))W82(local.h->vt,12))(local.h,3);return 0; }
 switch(STATE82) {
 case 0:
 if(W82(o,0x14)!=ID82) func_0808278C((i32)o,ITEM82);
 if(o[0x6A1]) {
 k=ITEM82;copyEntry82(&local.entry,&D_080FE6A0[k]);
 switch(k) {
 case 0: MSG82(11C);SHOW82(0xA8);STATE82=8;break;
 case 1:case 2:case 3:
 { u32 balance=W82(B82(o),0x1AA8); u32 f=0;if(local.entry.c>balance) f=1;
 if(f) {MSG82(158);SHOW82(0xA8);STATE82=4;}
 else {
 a=func_0800F970(B82(o)+0x1C38,local.entry.a);
 b=(u8)func_0800DC14(B82(o)+0x1C34)!=0;
 { u32 vv=func_0800B3F0(B82(o)+0x380,local.entry.a);
 if(a+b == -vv) {SHOW82(0xA8);MSG82(184);STATE82=4;}
 else STATE82=1; }
 } } break;
 case 4:case 5:case 6:func_08082614(o,0x17,local.entry.c);break;
 case 7:case 8:case 9:case 10:func_08082614(o,0x16,local.entry.c);break;
 }
 } else if((u16)(SceneContext_InputGetNewKeys(o)&2)) {
 if(o[0x6A8]) MSG82(1A8); else MSG82(1C4);
 SHOW82(0xA8);STATE82=11;
 }
 W82(o,0x14)=ID82;func_080C8A2C(o,W82(o,0x2A4));break;
 case 1:
 copyEntry82(&local.entry,&D_080FE6A0[ITEM82]);
 func_0809A6F8(B82(o)+0x1AA8,local.entry.c);
 func_080C7F74(o);
 if((u8)func_0800DC14(B82(o)+0x1C34)) {
 u8 *p1=B82(o)+0x1C34;
 func_0800DB0C(&local.t0,local.entry.a);
 func_0800DBC0(&local.stackItem,local.t0,1);
 func_080D314C(p1,&local.stackItem,2);
 MSG82(1EC);
 } else if(func_0800F970(B82(o)+0x1C38,local.entry.a)) {
 func_0800FEA8(B82(o)+0x1C38,local.entry.a,1);MSG82(1EC);
 } else {func_0800B588(B82(o)+0x380,local.entry.a,1);MSG82(1FC);}
 SHOW82(0xA9);
 remove82((MenuList *)(o+0x2A4),ID82);
 func_08082204(o);fin82(o+0x6A8,0,1,o);W82(o,0x14)=-1;STATE82=2;break;
 case 2:
 if(W82(o,0x350)==3) {MSG82(254);SHOW82(0xA8);STATE82=4;}break;
 case 3:
 if(W82(o,0x350)==3) {MSG82(254);STATE82=4;}break;
 case 4:
 if(W82(o,0x350)==3) {func_08050BE8(o+0x348);STATE82=0;W82(o,0x14)=-1;}break;
 case 5:
 if(W82(o,0x350)==3) {
 u8 *p2=o+0x348;
 func_08050B98(p2,(i32)D_080FEB48,(i32)D_080FEB58,0,0,0,0,0);
 func_08050BE8(p2);STATE82=6;
 }break;
 case 6: {
 u8 *q;u32 r;
 if(W82(o,0x350)!=3) break;
 q=o+0x348;r=(u32)func_08050B7C(q);
 switch(r) {
 case 1:
 MSG82(294);func_08050BDC(q,0xA8);
 switch(ITEM82) {
 case 4:func_0809E858(B82(o)+0x1DAC,0x23,W82(o,0x48E4));break;
 case 5:func_0809E858(B82(o)+0x1DAC,0x24,W82(o,0x48E4));break;
 case 6:func_0809E858(B82(o)+0x1DAC,0x25,W82(o,0x48E4));break;
 case 7:func_0809E858(B82(o)+0x1DAC,0x20,W82(o,0x48E4));break;
 case 8:func_0809E858(B82(o)+0x1DAC,0x21,W82(o,0x48E4));break;
 case 9:func_0809E858(B82(o)+0x1DAC,0x1F,W82(o,0x48E4));break;
 case 10:func_0809E858(B82(o)+0x1DAC,0x22,W82(o,0x48E4));break;
 }
 STATE82=10;o[0x6A8]=1;
 break;
 case 2: MSG82(2C4);func_08050BDC(q,0xA8);STATE82=3;break;
 }
 break;
 }
 case 8:
 if(W82(o,0x350)!=3) break;
 if((u8)func_0800DC14(B82(o)+0x1C34) ||
 (local.t1=func_0800DBF0(B82(o)+0x1C34),func_0800DB10(&local.t1)>47)) {
 for(i=0;i<func_0800F5D8(B82(o)+0x1C38);i++) {
 if(!(u8)func_0800DC14(func_0800FDF8(B82(o)+0x1C38,i))) {
 local.t2=func_0800DBF0(func_0800FDF8(B82(o)+0x1C38,i));
 if(func_0800DB10(&local.t2)<=47) break;
 }
 }
 if(i==func_0800F5D8(B82(o)+0x1C38)) {MSG82(2F0);SHOW82(0xA8);STATE82=4;break;}
 }
 if(!(u8)func_0800F170(B82(o)+0x1C2C) && func_0800F1E4(B82(o)+0x1C2C)==1) {
 { i32 flag=0;
 if(!TYPE82(local.t3,18) && !TYPE82(local.t4,19) && !TYPE82(local.t5,20) && !TYPE82(local.t6,21))
 flag=!TYPE82(local.t7,28);
 if(!flag) goto activate;
 }}
 for(i=0;i<func_0800F5D8(B82(o)+0x1C38);i++) {
 { i32 flag=0;
 if(TYPEB82(local.t8,18)||TYPEB82(local.t9,19)||TYPEB82(local.t10,20)||TYPEB82(local.t11,21)||TYPEB82(local.t12,28)) flag=1;
 if(flag) break;
 }}
 if(i==func_0800F5D8(B82(o)+0x1C38)) {MSG82(340);SHOW82(0xA8);STATE82=4;break;}
 activate:
 {MenuHandle *hh=local.h;i32 id=0x889;ScreenFade_StartTowardFull(&hh->payload,id,1,1);}
 owncall82(SceneContext_GetTaskQueue(o),local.h);
 STATE82=12;break;
 case 9:
 {u32 k=W82(o,0x48D8)>>3;
 switch(W82(o,0x48DC)) {case 18:i=0;break;case 19:i=1;break;case 20:i=2;break;case 21:i=3;break;case 28:i=4;break;default:i=0;break;}
 { u32 n=5*k+i+1; func_0809E858(B82(o)+0x1DAC,n,W82(o,0x48E4)); }}
 v=1;
 switch(W82(o,0x48D8)>>3) {case 0:v=1;break;case 1:v=0;break;case 2:v=2;break;case 3:v=3;break;case 4:v=4;break;case 5:v=5;break;}
 if(!(W82(o,0x48D8)&7)) func_0800EF94(func_0800EB0C(B82(o)+0x1BD8,v),i+1);
 STATE82=10;break;
 case 10:
 flag=0;
 if(!(u8)func_0800F170(B82(o)+0x1C2C) && func_0800F1E4(B82(o)+0x1C2C)==1) {
 local.t13=func_0800F238(B82(o)+0x1C2C);
 if(eq82b(func_0800DF34(&local.t13),o)) flag=1;

 }
 if(flag) func_0800F370(B82(o)+0x1C2C);
 else {
 { u8 *p; u32 slot=func_0800F6F4(B82(o)+0x1C38,W82(o,0x48DC));
 p=func_0800FCBC(B82(o)+0x1C38,slot);
 func_0800EFCC(&local.emptyRecord);W82(p,0)=local.emptyRecord; }
 }
 func_0809A6F8(B82(o)+0x1AA8,W82(o,0x48E0));func_080C7F74(o);
 {u8 *p=B82(o)+0x1BD8;
 setdesc(&local.descriptor,7,40,4,56,1);
 { u8 *an=local.animation;u8 z=0; func_080D314C(an,&local.descriptor,6);an[6]=z; }
 func_0800EB14(p,local.animation);
 }MSG82(294);SHOW82(0xA8);STATE82=11;break;
 case 11:
 if(W82(o,0x350)==3 && !BUSY82(local.h)) {
 done=1;{i32 id=0x889;ScreenFade_StartTowardFull(&local.h->payload,id,1,1);}
 owncall82(SceneContext_GetTaskQueue(o),local.h);
 }break;
 case 12:
 if(!BUSY82(local.h)) {
 if(o[0x6A8]) {((void (*)(void *,i32))W82(local.h->vt,12))(local.h,3);return 2;}
 ((void (*)(void *,i32))W82(local.h->vt,12))(local.h,3);return 1;
 }break;
 }
 tick:func_080C90D0(o);
 }
}
