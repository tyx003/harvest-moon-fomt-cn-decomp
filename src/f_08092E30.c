/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u16 setH(i16 *t,u16 v){*t=v;return v;}
#define setup93394(p,t,v,off) (*(i16*)((u8*)(p)+(off))=*(t)=(v))

extern void SceneContext_SetDisplayFlagAndWait(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);
extern void *SceneContext_GetDisplayRegs(void*),*SceneContext_GetInput(void*),*SceneContext_GetResourceQueue(void*),*SceneContext_GetTaskQueue(void*),*SceneContext_GetEvents(void*);
extern void DmaTransfer_FillMemoryDma3(u32,void*,u32),DmaTransfer_CopyMemoryDma3(void*,void*,u32);
extern void func_08050AE8(void*),func_08050BDC(void*,i32),func_08050BF4(void*,i32);
extern i32 func_0809F874(void*,i32);
extern void func_080D0150(void),func_080D07C4(i32,void(*)(void)),func_0800050C(i32),func_08000540(i32,i32);
extern void *func_080005D4(u32);
extern void ScreenFade_StateConstruct(void*,void*),ScreenFade_StartTowardZero(void*,i32,i32,i32),ScreenFade_StartTowardFull(void*,i32,i32,i32);
extern i32 func_08050AC0(void*),func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
extern void func_08050B18(void*,void*),func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
extern i32 func_08050B7C(void*);
extern void func_08094308(void*);
extern u32 func_080943A4(void*);
extern i32 func_080943B0(void*),func_080943C0(void*),func_080943C4(void*),func_080943C8(void*),func_080943CC(void*),func_080943D0(void*),func_080943D4(void*);
extern u8 *func_08094430(void*);
extern void func_08094404(void*,void*),func_08094410(void*,void*),func_08094420(void*,void*);
extern void *func_080D31B0(void*,void*,u32),*func_080D314C(void*,void*,u32);
extern u32 func_080D3330(void*);
extern void func_080CFB70(void);
extern u32 D_080E4FC0[],D_080F97CC[],D_080F97D0[],D_080F97D4[];
extern u8 D_080FFFC0[],D_080FFFE0[],D_08100004[],D_08100060[],D_081000D4[],D_081000F4[],D_08100118[];
#define W(p,n) (*(u32*)((u8*)(p)+(n)))
#define P(p,n) (*(u8**)((u8*)(p)+(n)))
#define H(p,n) (*(u16*)((u8*)(p)+(n)))
#define CALL(p,n) (((i32(*)(void*))P(P(p,0),n))(p))
static inline void SetSt(u8 *o,i32 n){W(o,0x3e8)=n; o[0x3ec]=1;}
#define SETSTATE(n) SetSt(o,n)
enum KK{KN=-1,K0};
static inline void Rel(u8*a,i32 k){ScreenFade_StartTowardFull(a+12,k,1,1);}
static inline i32 Upd(void*w,void*a,void*b,void*c,void*d,void*e,void*x){return func_08050AC8(w,a,b,c,d,e,x);}
static inline void St(u8 *o,i32 n){W(o,0x3e8)=n;}
static inline u8 *Base(u8*p,u32 k){return p+k;}
static inline void Names(u8 *o,u8*buf0,u8*buf1,u8*buf2){u8 **pa=(u8**)(o+0x1c8),**pb; u8*dst,*b; u32 n;
 {u8 *a0=*pa; b=buf0; func_08094404(a0,b);} pb=(u8**)(o+0x1cc); dst=(*pb)+0x21e0;n=func_080D3330(b);if(n>14)n=14;func_080D314C(dst,b,n);dst[n]=0;
 {u8 *a0=*pa; b=buf1; func_08094410(a0,b);}dst=(*pb)+0x21f0;n=func_080D3330(b);if(n>14)n=14;func_080D314C(dst,b,n);dst[n]=0;
 {u8 *a0=*pa; b=buf2; func_08094420(a0,b);}dst=(*pb)+0x2200;n=func_080D3330(b);if(n>14)n=14;func_080D314C(dst,b,n);dst[n]=0;}
void func_08092E30(u8 *o)
{
 vu16 tmp;
 struct{u8 *p; struct{u8 q[3];} e[0];} ownv;
#define owned ownv.p
 struct{u8 *p[2]; struct{u8 q[3];} e[0];} pairv;
 u8 buf0[16],buf1[16],buf2[16];
 i32 done; u32 zero; u8 *f7;

 void *a;
 i32 v;
 u8 busy;
 SceneContext_SetDisplayFlagAndWait(o);
 setup93394(SceneContext_GetDisplayRegs(o),&tmp,0x1d40,8);
 setup93394(SceneContext_GetDisplayRegs(o),&tmp,0x1e41,10);
 setup93394(SceneContext_GetDisplayRegs(o),&tmp,0x1f42,12);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF000),0x800);
 DmaTransfer_FillMemoryDma3(-1,(void*)(MEM_VRAM + 0xF800),0x800);
 DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0x7FE0),0x8000);
 {i16 *r=SceneContext_GetDisplayRegs(o); *r=(tmp=0x1640, zero=0, 0x1640);}
 DmaTransfer_CopyMemoryDma3((void*)D_080F97CC[0],(void*)MEM_VRAM,D_080F97D0[0]);
 DmaTransfer_FillMemoryDma3(0x30003,(void*)(MEM_VRAM + 0xF800),0x800);
 DmaTransfer_CopyMemoryDma3((void*)D_080F97D4[0],(void*)MEM_PALETTE,32);
 DmaTransfer_FillMemoryDma3(0x3ff03ff,(void*)(MEM_VRAM + 0xF000),0x800);
 { u8 *anim=o+0x1d0;
 func_08050AE8(anim); func_08050BDC(anim,56);
 func_08050BF4(anim,func_0809F874(P(o,0x1cc)+0x1cd4,31));
 }
 func_080D07C4(7,(void(*)(void))0x080CFF89);
 func_0800050C(128); func_08000540(0,128);
 {u8 *r=SceneContext_GetDisplayRegs(o); tmp=63; *(i16*)(r+0x50)=63;}
 { u8 *ow=func_080005D4(16); u8 *g; void *a;
 a=SceneContext_GetDisplayRegs(o);
 W(ow,0)=zero;W(ow,4)=zero;P(ow,8)=(u8*)D_080E4FC0;
 g=ow+12; ScreenFade_StateConstruct(g,a); owned=ow;
 ScreenFade_StartTowardZero(g,0x889,1,1);
 {void *m=SceneContext_GetTaskQueue(o);
 ((void(*)(void*,void*))P(P(m,8),16))(m,owned);}
 }
 done=0;

 do {
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 CALL(o+8,12);
 W(o,0x1d8)=func_08050AC0(o+0x1d0);
 { void *a,*b,*c,*d,*e;
 a=SceneContext_GetInput(o);b=SceneContext_GetResourceQueue(o);c=SceneContext_GetDisplayRegs(o);d=SceneContext_GetTaskQueue(o);
 W(o,0x1dc)=Upd(o+0x1d0,a,b,c,d,SceneContext_GetEvents(o),o+0x1d4);
 }
 if(o[0x3ec]){
 o[0x3ec]=0; lsw:
 switch(W(o,0x3e8)){
 case 0:case 1:case 2:case 3:case 4:case 5:break;
 case 6:
 {i32 r=CALL(o+8,24);
 if(r==1) goto c1; if(r>1){ if(r==2) goto c2; if(r==3) goto c3; } break;
 c1: func_08050B18(o+0x1d0,D_080FFFC0);func_08050BDC(o+0x1d0,56); break;
 c2: func_08050B18(o+0x1d0,D_080FFFE0);func_08050BDC(o+0x1d0,58); break;
 c3: func_08050B18(o+0x1d0,D_08100004);func_08050BDC(o+0x1d0,58); break;
 }
 case 7:case 8:break;
 }
 }
 switch(W(o,0x3e8)){
 case 0:
 func_08050B18(o+0x1d0,D_08100060);func_08050BDC(o+0x1d0,56);
 SETSTATE(1);break;
 case 1:
 if(W(o,0x1dc)==3){ SETSTATE(2); }break;
 case 2:
 func_08050BBC(o+0x1d0,D_081000D4,(u8*)0x080FFF2C,(u8*)0x080FFF34,0,0,0);
 func_08050BDC(o+0x1d0,57);SETSTATE(3);break;
 case 3:
 if(W(o,0x1dc)==3){
 {i32 v=func_08050B7C(o+0x1d0);
 switch(v){
 case 1:SETSTATE(4);break;
 case 2:func_08050B18(o+0x1d0,D_081000F4);func_08050BDC(o+0x1d0,58);St(o,7);{u32 one; o[0x3ec]=(one=1); W(o,0x1c4)=one;}break;
 }}
 }break;
 case 4:{
 i32 x0,x1,x2,x3,x4,x5,x6;
 func_08094308(P(o,0x1c8));
 x0=func_080943A4(P(o,0x1c8));x1=func_080943B0(P(o,0x1c8));x2=func_080943C0(P(o,0x1c8));x3=func_080943C4(P(o,0x1c8));x4=func_080943C8(P(o,0x1c8));x5=func_080943CC(P(o,0x1c8));x6=func_080943D0(P(o,0x1c8));
 ((void(*)(void*,i32,i32,i32,i32,i32,i32,i32))P(P(o,8),8))(o+8,x0,x1,x2,x3,x4,x5,x6);
 SETSTATE(5);break;
 }
 case 5:
 o[0x3ec]=1;
 if((u8)CALL(o+8,20)){
 i32 v=CALL(o+8,24);
 if(v==0){
 u8 *src,*dst,*end;
 u32 n;
 func_08050B18(o+0x1d0,D_08100118);func_08050BDC(o+0x1d0,57);SETSTATE(7);W(o,0x1c4)=v; v=1;
 {i32 v=func_080943D4(P(o,0x1c8)); W(Base(P(o,0x1cc),0x21cc),4)=v;}
 src=func_08094430(P(o,0x1c8));dst=P(o,0x1cc)+0x21d4;end=src+8;
 if(end!=src){n=end-src;dst=(u8*)func_080D31B0(dst,src,n)+n;}
 {void *pp=&pairv; *(u8**)&pairv=end;*(u8**)((u8*)&pairv+4)=dst;func_080D314C(pp,pp,8);}
 Names(o,buf0,buf1,buf2);
 }else{SETSTATE(6);}
 }break;
 case 6:
 if(func_08050AC0(o+0x1d0)==3){
 {i32 v=CALL(o+8,24);
 switch(v){
 case 3:func_08050B18(o+0x1d0,D_080FFFC0);func_08050BDC(o+0x1d0,56);SETSTATE(7);W(o,0x1c4)=2;break;
 case 2:func_08050B18(o+0x1d0,D_080FFFC0);func_08050BDC(o+0x1d0,56);
 default:St(o,7);{u32 one; o[0x3ec]=(one=1); W(o,0x1c4)=one;}break;
 }}
 }break;
 case 7:
 if(W(o,0x1dc)==3){
 func_080CFB70();done=1;{u8 *a=owned; i32 id=0x889; ScreenFade_StartTowardFull(a+12,id,1,1);}
 a=SceneContext_GetTaskQueue(o);((void(*)(void*,void*))P(P(a,8),16))(a,owned);
 SETSTATE(8);
 }break;
 case 8:break;
 }
 CALL(o+8,16);
 busy=W(owned,0)!=0;
 }while(!done||busy);
 ((void(*)(void*,i32))P(P(owned,8),12))(owned,3);
}
