/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E4FC0[];
void *func_080005D4(i32);
void *TilePaletteManager_PalettePool_AllocHandle(void *);
void TilePaletteManager_PalettePool_ReleaseHandle(void *,void *);
void SceneContext_SetDisplayFlagAndWait(void *);
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
u32 SceneContext_InputGetHeldKeys(void *);
u32 SceneContext_InputGetNewKeys(void *);
u32 SceneContext_InputGetRepeatKeys(void *);
u8 *SceneContext_GetDisplayRegs(void *);
u8 *SceneContext_GetTaskQueue(void *);
void SoundManager_PlaySongById(void *,i32);
void ScreenFade_StateConstruct(void *,void *);
void ScreenFade_StartTowardZero(void *,i32,i32,i32);
void ScreenFade_StartTowardFull(void *,i32,i32,i32);
void func_08050BDC(void *,i32);
void func_08050BE8(void *);
void func_08057CB4(void *,i32);
void func_08059510(void *,i32);
void func_08059608(void *);
void func_08059A24(void *);
void func_08059D6C(void *,i32);
void func_0805A17C(void *);
void func_0805A268(void *,i32);
void func_0805A4B8(void *);
void func_0805A850(void *);
void func_0805AA5C(void *);
void func_0805B0D4(void *);
void func_0805B97C(void *);
void func_0805C554(void *);
i32 func_0805C6B4(void *);
void func_0805E5A4(void *,i32);
void func_0809A6F8(void *,i32);
i32 func_0809AC2C(void *);
void func_0809ACA4(void *);
i32 func_080D0688(i32,i32);
#define H(n) (*(i16 *)(p+(n)))
#define U(n) (*(u16 *)(p+(n)))
#define FU(n) (((struct{u8 pad[n]; u16 f;} *)p)->f)
#define EH(i) ((E588 *)({u8 *e_=p+(i)*44; e_;}))
#define FB(n) (((struct{u8 pad[n]; u8 f;} *)p)->f)
#define B(n) (*(u8 *)(p+(n)))
#define W(n) (*(i32 *)(p+(n)))
#define P(n) (*(u8 **)(p+(n)))
typedef struct { u8 pad[0x1129]; u8 b49; u8 b4a; u8 pad2; u16 h4c; u8 pad3[6]; u16 h54; u16 h56; } E588;
typedef struct { void **pp; void *x; } Ref588;
static inline void refset(Ref588 *r, void **pp){ r->pp=pp; r->x=0; *r->pp=0; }
#define EXIT(T) do{ void **pt=&tmp; Ref588 ref; tmp=0; refset(&ref,pt); *out=0;  if(tmp)((T (*)(void *,i32))(*(void **)(*(u8 **)tmp+8)))(tmp,3);  {u8 *o=owner; if(o)((T (*)(void *,i32))(*(void **)(*(u8 **)(o+8)+12)))(o,3);}  return out; }while(0)
#define DISPATCH do{u8 *q_=SceneContext_GetTaskQueue(p); ((void (*)(void *,void *))(*(void **)(*(u8 **)(q_+8)+16)))(q_,owner);}while(0)
#define SND(fn) {u8 *o_=owner; i32 id_=0x889; fn(o_+12,id_,1,1);}
#define SOUND(n) SoundManager_PlaySongById(p+0x1c,n)
static inline void dispatch588(u8 *p, u8 *o) {
 u8 *q;
 q=SceneContext_GetTaskQueue(p);
 ((void (*)(void *,void *))(*(void **)(*(u8 **)(q+8)+16)))(q,o);
}
#define reset588(p,off,refill) do{ u8 *q_=(p)+(off);  TilePaletteManager_PalettePool_ReleaseHandle(q_,*(void **)(q_+4));  *(void **)(q_+4)=(refill)?TilePaletteManager_PalettePool_AllocHandle(q_):0; }while(0)
void *func_0805863C(void **out,u8 *p) {
 volatile u16 color;
 u8 * volatile owner;
 void *tmp;
 i32 i,delta,flag;
 SceneContext_SetDisplayFlagAndWait(p);
 {u8 *d_=SceneContext_GetDisplayRegs(p); color=0x3f; *(u16 *)(d_+0x50)=0x3f;}
 {u8 *t=func_080005D4(16); u8 *d_=SceneContext_GetDisplayRegs(p);
 *(i32 *)t=0; *(i32 *)(t+4)=0; *(void **)(t+8)=D_080E4FC0;
 ScreenFade_StateConstruct(t+12,d_); owner=t;}
 func_08050BDC(P(16),0x75);
 {i32 i; for(i=0;i<4;i++){
 u8 *q=p+i*44; u8 *e; i32 o;
 ((E588 *)q)->h4c=*(u8 *)(((e=P(8))+(o=i*8))+0x2c2a);
 ((E588 *)q)->b49=*(u8 *)((P(8)+o)+0x2c28);
 ((E588 *)q)->b4a=*(u8 *)((P(8)+o)+0x2c29);
 ((E588 *)q)->h54=*(u16 *)((P(8)+o)+0x2c2c);
 ((E588 *)q)->h56=0;
 }}
 func_0805C554(p);
 ((i8 *)P(8))[0x2c4a]&=~0x40; ((i8 *)P(8))[0x2c4a]&=0x7f;
 if(B(0x1108)) H(0x1104)=13;
 else {
 func_08059A24(p);func_08059D6C(p,0);func_0805A17C(p);
 SND(ScreenFade_StartTowardZero);DISPATCH;
 }
 while(H(0x1104)!=13) {
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 switch(H(0x1104)) {
 case 0:
 {u8 f0=*(i32 *)owner!=0;
 if(!f0){H(0x10ea)=f0;H(0x1104)++;}}break;
 case 1:
 if(!B(0x1106)){
 if((u16)(SceneContext_InputGetHeldKeys(p)&4)){
 {u8 *d_=SceneContext_GetDisplayRegs(p); color=0xc40; *(u16 *)(d_)=0xc40;}
 {u8 *d_=SceneContext_GetDisplayRegs(p); color=0x1f49; *(u16 *)(d_+12)=0x1f49;}
 B(0x1106)=1;break;}
 }else {
 flag=(u8)(SceneContext_InputGetHeldKeys(p)&4);
 if(!flag){
 {u8 *d_=SceneContext_GetDisplayRegs(p); color=0x1e40; *(u16 *)(d_)=0x1e40;}
 {u8 *d_=SceneContext_GetDisplayRegs(p); color=0x1d41; *(u16 *)(d_+12)=0x1d41;}
 B(0x1106)=flag;}break;
 }
 if((u16)(SceneContext_InputGetNewKeys(p)&0x40)){FU(0x10ea)=H(0x10ea)>0?U(0x10ea)-1:4;SOUND(0xcb);}
 else if((u16)(SceneContext_InputGetNewKeys(p)&0x80)){FU(0x10ea)=H(0x10ea)<4?U(0x10ea)+1:0;SOUND(0xcb);}
 if(H(0x10ea)!=4){
 delta=0;
 if((u16)(SceneContext_InputGetRepeatKeys(p)&0x10))delta=1;
 else if((u16)(SceneContext_InputGetRepeatKeys(p)&0x20))delta=-1;
 else if(({u32 k=SceneContext_InputGetRepeatKeys(p); k>>=8; k&1;}))delta=10;
 else if(({u32 k=SceneContext_InputGetRepeatKeys(p); k>>=8; k&2;}))delta=-10;
 if(delta){func_08059510(p,delta);SOUND(0xcb);break;}
 }
 if((u16)(SceneContext_InputGetNewKeys(p)&2)){SOUND(0xc6);B(0x1109)=0;FU(0x1104)=2;break;}
 flag=0;
 if((u16)(SceneContext_InputGetNewKeys(p)&8)||((u16)(SceneContext_InputGetNewKeys(p)&1)&&H(0x10ea)==4))flag=1;
 if(flag){SOUND(0xc5);H(0x1100)=0;
 {i32 i; for(i=0;i<4;i++)U(0x1100)+=EH(i)->h56;}
 if(H(0x1100)>0){B(0x1109)=0;H(0x1104)=7;}else{B(0x1109)=0;FU(0x1104)=2;}}
 break;
 case 2:case 3:case 4:
 func_08059608(p);
 if(B(0x1109)==2){if(!B(0x110a))H(0x1104)=5;else{H(0x1104)=1;func_0805A17C(p);}}break;
 case 7:case 8:case 9:
 func_08059608(p);
 if(B(0x1109)==2){if(!B(0x110a))H(0x1104)=10;else{H(0x1104)=1;func_0805A17C(p);}}break;
 case 5:case 10:
 SND(ScreenFade_StartTowardFull);DISPATCH;H(0x1104)++;break;
 case 11:
 {u8 f=*(i32 *)owner!=0;
 if(!f){func_0809A6F8(P(8)+0x1aa8,H(0x1100)*50);W(0x10f0)-=H(0x1100)*50;H(0x1104)=13;}}break;
 case 6:
 {u8 f1=*(i32 *)owner!=0;
 if(!f1){P(8)[0x2c4a]|=0x40;EXIT(i32);}}break;
 }
 func_0805A268(p,0);func_0805A4B8(p);
 }
 SceneContext_SetDisplayFlagAndWait(p);
 reset588(p,0x608,0);reset588(p,0x618,0);reset588(p,0x620,0);reset588(p,0x648,0);
 reset588(p,0x5c8,1);reset588(p,0x5d8,1);reset588(p,0x5e8,1);reset588(p,0x5f8,1);reset588(p,0x638,1);
 func_0805A850(p);func_0805AA5C(p);func_0805B0D4(p);SoundManager_PlaySongById(p+24,0x21);
 SND(ScreenFade_StartTowardZero);DISPATCH;
 while(H(0x1104)!=29){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 flag=0;
 if((u16)(SceneContext_InputGetNewKeys(p)&8)){u8 t=B(0x1107)&2; flag=t!=0;}
 if(flag){B(0x1107)^=1;if(B(0x1107)&1)SOUND(0xb8);}
 if(B(0x1107)&1){func_0805B97C(p);continue;}
 switch((i16)(H(0x1104)-13)){
 case 0:
 {u8 f2=*(i32 *)owner!=0;
 if(!f2){B(0x1109)=f2;if(!B(0x10ee)){func_08050BE8(P(16));H(0x1104)=22;}else{func_08050BDC(P(16),0x75);H(0x1104)++;}}}break;
 case 1:case 2:case 3:case 4:case 5:case 6:case 7:case 8:
 func_08059608(p);if(B(0x1109)==2){B(0x1109)=0;func_08050BE8(P(16));H(0x1104)++;}break;
 case 9:
 W(0x11c4)=U(0x112c);W(0x11c8)=U(0x1158);W(0x11cc)=U(0x1184);W(0x11d0)=U(0x11b0);
 W(0x11d8)=func_0809AC2C(P(0x11bc));func_08059608(p);
 if(B(0x1109)==2){H(0x1104)++;H(0x10e6)=120;FB(0x1107)|=2;}break;
 case 10:
 {i32 z; i32 t=U(0x10e6)-1; z=0; U(0x10e6)=t;
 if((i16)t<=0){
 func_0805E5A4(p+0x208,0x766);func_0805E5A4(p+0x240,0x742);func_0805E5A4(p+0x278,0x74e);
 func_0805E5A4(p+0x2b0,0x75a);func_0805E5A4(p+0x2e8,0x772);
 H(0x10dc)=z;{u8 *s_=p+0x1c; i32 i; for(i=3;i>=0;i--)H(4318 + i*2)=i;
 SoundManager_PlaySongById(s_,0xb9);}H(0x1104)++;}}break;
 case 11:
 if(func_0805C6B4(p)>3){H(0x10e6)=120;H(0x1104)++;}
 func_0805AA5C(p);break;
 case 12:
 if(--H(0x10e6)<=0){
 if(B(0x10ee)==1&&H(0x10de)==2){P(8)[0x2c4a]|=0x80;func_0809ACA4(P(0x11bc));}
 {i32 z; u8 t=B(0x1107)&0xfd; z=0; B(0x1107)=t; B(0x1109)=z;}H(0x1104)++;}break;
 case 13:
 W(0x11c4)=EH(H(0x10de))->h4c;W(0x11c8)=EH(H(0x10e0))->h4c;
 W(0x11cc)=EH(H(0x10e2))->h4c;W(0x11d0)=EH(H(0x10e4))->h4c;
 func_08059608(p);if(B(0x1109)==2)H(0x1104)++;break;
 case 14:
 SND(ScreenFade_StartTowardFull);DISPATCH;H(0x1104)++;break;
 case 15:{u8 f=*(i32 *)owner!=0; if(!f)H(0x1104)++;}break;
 }
 func_0805B97C(p);
 }
 SceneContext_SetDisplayFlagAndWait(p);
 for(i=0;i<4;i++){reset588(p,0x660+i*24,0);reset588(p,0x668+i*24,0);}
 reset588(p,0x608,1);reset588(p,0x618,1);reset588(p,0x620,1);
 FU(0x10ea)=0xffff;func_08059A24(p);func_08059D6C(p,1);
 FU(0x10fe)=EH(H(0x10de))->h56*EH(H(0x10de))->h54;
 SND(ScreenFade_StartTowardZero);DISPATCH;
 while(H(0x1104)!=36){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 switch((i16)(H(0x1104)-29)){
 case 0:
 {u8 f3=*(i32 *)owner!=0;
 if(!f3){func_08050BE8(P(16));B(0x1109)=f3;H(0x1104)++;}}break;
 case 1:
 W(0x11d4)=H(0x10fc)+1;func_08059608(p);
 {i32 z; if(B(0x1109)==2){H(0x1102)=(z=0,8);H(0x1100)=z;H(0x10e6)=60;H(0x1104)++;}}break;
 case 2:
 if((u16)(SceneContext_InputGetNewKeys(p)&1)){H(0x1102)=0;flag=H(0x10e6);
 if(!flag){W(0x10f8)+=H(0x10fe);if(W(0x10f8)>99999)W(0x10f8)=99999;H(0x10fe)=flag;SOUND(0xba);}}
 if(H(0x10e6)>0){H(0x10e6)--;break;}
 if(H(0x10fe)>0){
 SOUND(0xba);H(0x10fe)--;W(0x10f8)++;if(W(0x10f8)>99999)W(0x10f8)=99999;
 H(0x1100)++;if((i16)(func_080D0688(H(0x1100),5))==0&&H(0x1102)>0)H(0x1102)--;
 FU(0x10e6)=U(0x1102);
 }else {
 ((struct{u8 pad[0x2c48]; u32 lo:2; u32 v:17; u32 hi:13;} *)P(8))->v=W(0x10f8);
 H(0x10e6)=30;H(0x1104)++;}break;
 case 3:
 {i32 z; i32 t=U(0x10e6)-1; z=0; U(0x10e6)=t; if((i16)t>0){func_08050BDC(P(16),0x75);B(0x1109)=z;H(0x1104)++;}}break;
 case 4:
 func_08059608(p);if(B(0x1109)==2&&((u16)(SceneContext_InputGetNewKeys(p)&1)))H(0x1104)++;break;
 case 5:
 SND(ScreenFade_StartTowardFull);DISPATCH;H(0x1104)++;break;
 case 6:
 {u8 f=*(i32 *)owner!=0; if(!f){H(0x1104)++;func_08057CB4(P(8)+0x2c1c,1);}}break;
 case 7: break;
 }
 func_0805A268(p,1);func_0805A4B8(p);
 }
 EXIT(void);
}
