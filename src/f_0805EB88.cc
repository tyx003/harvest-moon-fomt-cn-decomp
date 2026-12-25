/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct IntroObject {virtual ~IntroObject();};
template<class T>struct IntroOwner;
template<class T>struct IntroRef {IntroOwner<T>&source;T*value;IntroRef(IntroOwner<T>&s,T*v):source(s),value(v){}};
template<class T>struct IntroOwner{
 T*ptr;IntroOwner(T*p=0):ptr(p){}
 IntroOwner(const IntroRef<T>&r){T*v=r.value;r.source.ptr=0;ptr=v;}
 IntroOwner(const IntroOwner&a):ptr(a.ptr){const_cast<IntroOwner&>(a).ptr=0;}
 ~IntroOwner(){delete ptr;}IntroRef<T> Move(){return IntroRef<T>(*this,ptr);}
};
struct IntroMask{u16 value;IntroMask(){}IntroMask(u16 v):value(v){}IntroMask(const IntroMask&m):value(m.value){}IntroMask&operator=(const IntroMask&m){value=m.value;return *this;}};
struct IntroUpload {u32 a,b,c,d;~IntroUpload(){}};
struct IntroVector{IntroUpload*begin,*end;u32 unused;IntroUpload*limit;};
struct IntroController{u32 busy,other;void**vtable;u32 handle;};
namespace IntroCalls{extern "C"{
 void SceneContext_SetDisplayFlagAndWait(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);
 u8*SceneContext_GetDisplayRegs(void*);u8*SceneContext_GetTaskQueue(void*);IntroVector*SceneContext_GetTransferQueue(void*);
 void*func_080005D4(u32);void ScreenFade_StateConstruct(void*,void*);
 void ScreenFade_StartTowardZero(void*,i16,i32,i32);void ScreenFade_StartTowardFull(void*,i16,i32,i32);
 void func_0805F8FC(void*);void SoundManager_PlaySongById(void*,i32);void func_0805F338(void*);
 void DmaTransfer_BuildCopyDescriptor(IntroUpload*,void*,void*,u32);
 void*func_080CFA7C(u32);void func_080CFAE4(void*);void*func_080D3378(u32);
 extern void*D_080E4FC0[];
}}
struct IntroControlOwner{IntroController*ptr;IntroControlOwner(IntroController*p):ptr(p){}~IntroControlOwner(){if(ptr)((void(*)(void*,int))ptr->vtable[3])(ptr,3);}};
static inline void introAttach(u8*p,IntroController*c){void(**v)(void*,void*)=*(void(***)(void*,void*))(p+8);v[4](p,c);}
static inline const u32&introMax(const u32&a,const u32&b){return a<b?b:a;}
static inline void introCon(IntroUpload*p,const IntroUpload*v){if(p!=0)*p=*v;}
static inline const u32*introMaxP(const u32*a,const u32*b){return *a<*b?b:a;}
static inline IntroUpload*introOom(u32 n){void*r=IntroCalls::func_080CFA7C(n);if(r==0)r=IntroCalls::func_080D3378(n);return (IntroUpload*)r;}
static inline IntroUpload*introAlloc(u32 n){IntroUpload*r;if(n!=0)r=introOom(n*sizeof(IntroUpload));else r=0;return r;}
static inline IntroUpload*introCopy(IntroUpload*first,IntroUpload*last,IntroUpload*result){for(;first!=last;++first,++result)introCon(result,first);return result;}
static inline IntroUpload*introFillN(IntroUpload*first,u32 n,const IntroUpload*x){IntroUpload*cur=first;for(;n>0;--n,++cur)introCon(cur,x);return cur;}
static inline void introSet(IntroVector*v,IntroUpload*s,IntroUpload*f,IntroUpload*e){v->begin=s;v->end=f;v->limit=e;}
static inline void introPush(IntroVector*v,const IntroUpload&xr){
 const IntroUpload*x=&xr;
 if(v->end!=v->limit){introCon(v->end,x);++v->end;}
 else{
  IntroUpload*pos=v->end;u32 count;u32 one;u32 len;IntroUpload*ns;IntroUpload*nf;
  one=1;count=v->end-v->begin;
  len=count+*introMaxP(&count,&one);
  ns=introAlloc(len);nf=ns;
  nf=introCopy(v->begin,pos,nf);
  if(one==1){introCon(nf,x);++nf;}else nf=introFillN(nf,one,x);
  {IntroUpload*e=v->end;IntroUpload*f=v->begin;for(;f!=e;++f);}
  if(v->begin!=0)IntroCalls::func_080CFAE4(v->begin);
  introSet(v,ns,nf,ns+len);
 }
}
struct IntroScreen{u8 padding[0x6420];i16 index,state,selection,phase;};
struct IntroW{IntroUpload*x;i32 y;};
struct IntroFrame{IntroMask h;IntroController*rec;IntroUpload v;u32 count,one,count2,one2;IntroW w;};
static inline IntroUpload*introMk(IntroUpload*e,void*s,void*d,u32 n){IntroCalls::DmaTransfer_BuildCopyDescriptor(e,s,d,n);return e;}
#define PUSHC(V,X,CNT,ONE) { if((V)->end!=(V)->limit){introCon((V)->end,X);++(V)->end;} else{ IntroUpload*pos=(V)->end;u32 len;IntroUpload*ns;IntroUpload*nf; ONE=1;CNT=(V)->end-(V)->begin; len=CNT+*introMaxP(&CNT,&ONE); ns=introAlloc(len);nf=ns; nf=introCopy((V)->begin,pos,nf); if(ONE==1){introCon(nf,X);++nf;}else nf=introFillN(nf,ONE,X); {IntroUpload*e=(V)->end;IntroUpload*f=(V)->begin;for(;f!=e;++f);} if((V)->begin!=0)IntroCalls::func_080CFAE4((V)->begin); introSet(V,ns,nf,ns+len); } }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern "C" void**func_0805EB88(void**arg0,u8*p){
 using namespace IntroCalls;
 IntroFrame fr;u32 timer;u32 done;IntroUpload*x1;IntroUpload*pd;IntroW*pw;
 timer=0;done=0;
 SceneContext_SetDisplayFlagAndWait(p);*(IntroMask*)(SceneContext_GetDisplayRegs(p)+0x50)=(fr.h.value=63,fr.h);
 {IntroController*c=(IntroController*)func_080005D4(16);void*display=SceneContext_GetDisplayRegs(p);
 c->busy=done;c->other=done;c->vtable=D_080E4FC0;ScreenFade_StateConstruct(&c->handle,display);fr.rec=c;}
 func_0805F8FC(p);SoundManager_PlaySongById(p+0x18,37);
 {IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardZero(&r_->handle,id_,1,0);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);}
 ((IntroScreen*)p)->state=4;
 pd=&fr.v;pw=&fr.w;
 do{
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 switch(((IntroScreen*)p)->state){
 case 1:{IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardZero(&r_->handle,id_,2,0);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);} ((IntroScreen*)p)->state=4;break;
 case 2:{i32 t_=(i32)(timer<<16)-0x10000;timer=(u32)t_>>16;if(t_<0) ((IntroScreen*)p)->state=3;}break;
 case 3:{IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardZero(&r_->handle,id_,1,0);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);} ((IntroScreen*)p)->state=4;break;
 case 4:{u8 t_=fr.rec->busy!=0;if(t_==0){((IntroScreen*)p)->state=5;switch(((IntroScreen*)p)->index){case 1:case 11:case 12:timer=60;break;default:timer=0;}}}break;
 case 5:{i32 t_=(i32)(timer<<16)-0x10000;timer=(u32)t_>>16;if(t_<0){((IntroScreen*)p)->state=6;((IntroScreen*)p)->phase=0;switch(((IntroScreen*)p)->index){
 case 0:((IntroScreen*)p)->selection=0;break;case 1:((IntroScreen*)p)->selection=4;break;case 2:((IntroScreen*)p)->selection=5;break;
 case 9:((IntroScreen*)p)->selection=14;break;case 10:((IntroScreen*)p)->selection=16;break;case 11:((IntroScreen*)p)->selection=19;break;case 12:((IntroScreen*)p)->selection=22;break;case 13:((IntroScreen*)p)->selection=25;break;
 default:timer=180;((IntroScreen*)p)->phase=2;((IntroScreen*)p)->state=7;break;
 }}}break;
 case 6:if(((IntroScreen*)p)->phase==2)((IntroScreen*)p)->state=8;break;
 case 7:{i32 t_=(i32)(timer<<16)-0x10000;timer=(u32)t_>>16;if(t_<0) ((IntroScreen*)p)->state=8;}break;
 case 8:{
 u32 previous=*(u16*)&((IntroScreen*)p)->index;((IntroScreen*)p)->index=previous+1;
 if(((IntroScreen*)p)->index<=13){if((u16)(previous-8)<=2){{IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardFull(&r_->handle,id_,1,0);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);}}else{{IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardFull(&r_->handle,id_,2,0);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);}}((IntroScreen*)p)->state=9;}
 else{{IntroController*r_=fr.rec;i32 id_=0x889;ScreenFade_StartTowardFull(&r_->handle,id_,1,1);}{u8*q_=SceneContext_GetTaskQueue(p);void(**v_)(void*,void*)=*(void(***)(void*,void*))(q_+8);v_[4](q_,fr.rec);} ((IntroScreen*)p)->state=10;}
 }
 case 9:{u8 t_=fr.rec->busy!=0;if(t_==0){
 i32 image=-1;
 switch(((IntroScreen*)p)->index){
 case 1:image=0;((IntroScreen*)p)->state=1;break;
 case 2:case 13:{u16*d_=(u16*)SceneContext_GetDisplayRegs(p);u16*t_=&fr.h.value;*t_=0x1240;*d_=*t_;}((IntroScreen*)p)->state=1;break;
 case 9:{u16*d_=(u16*)SceneContext_GetDisplayRegs(p);u16*t_=&fr.h.value;*t_=0x1040;*d_=*t_;}((IntroScreen*)p)->state=3;break;
 case 3:case 4:case 5:case 6:case 7:case 8:image=(((IntroScreen*)p)->index-2)*2;((IntroScreen*)p)->state=1;break;
 case 10:((IntroScreen*)p)->state=3;image=(((IntroScreen*)p)->index-3)*2;break;
 case 11:timer=120;((IntroScreen*)p)->state=2;image=(((IntroScreen*)p)->index-3)*2;break;
 case 12:((IntroScreen*)p)->state=1;image=(((IntroScreen*)p)->index-3)*2;break;
 }
 if(image!=-1){
 {IntroVector*v=SceneContext_GetTransferQueue(p);
 introMk(&fr.v,image*1280+p+0x20,(void*)(MEM_VRAM + 0xF000),1280);{x1=pd;PUSHC(v,x1,fr.count,fr.one)}}
 {IntroVector*v=SceneContext_GetTransferQueue(p);introMk(&fr.v,image*1280+p+0x520,(void*)(MEM_VRAM + 0xE800),1280);{IntroUpload*x=pd;PUSHC(v,x,fr.count2,fr.one2)}}
 {u16*d_=(u16*)SceneContext_GetDisplayRegs(p);u16*t_=&fr.h.value;*t_=0x1c40;*d_=*t_;}
 }
 }}break;
 case 10:{u8 t_=fr.rec->busy!=0;if(t_==0)done=1;}break;
 }
 func_0805F338(p);
 }while(done==0);
 fr.v.a=0;
 fr.w.x=pd;
 pw->y=0;
 pd->a=0;
 *arg0=0;
 if(fr.v.a!=0){void*o=(void*)fr.v.a;((void(*)(void*,i32))(*(void***)o)[2])(o,3);}
 if(fr.rec!=0)((void(*)(void*,i32))fr.rec->vtable[3])(fr.rec,3);
 return arg0;
}
