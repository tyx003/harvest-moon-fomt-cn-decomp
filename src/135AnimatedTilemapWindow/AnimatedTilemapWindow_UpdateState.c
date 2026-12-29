#include "prelude.h"

#define AnimatedTilemapWindow_UpdateState func_0803B840
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void func_080D35C0(void*,i32,void*);
i32 func_080D0B86(i32,i32);
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
#define W(p,o) (*(u32*)((u8*)(p)+(o)))
#define B(p,o) (*((u8*)(p)+(o)))
typedef struct __attribute__((packed)) {u8 pad[11];u32 low:7;u32 state:8;u32 rest:1;} BitsBC;
#define STATE(p) ((i32)((BitsBC*)(p))->state)
static inline void dispatchBC(void *p,void *q,int n){((void(*)(void*,void*))(*(void**)((u8*)W(p,8)+n)))(p,q);}
static inline u16 *regBC(u8 *v,int offset){return (u16*)(v+offset);}
static inline void st(volatile u16*t,u32 v){*t=v;}
static inline void wv(u8*v,u32 o,u32 k,u32 val){*(u16*)((o+k)+(u32)v)=val;}
#define wo(T,V,O,K,VAL) ({volatile u16*_t=(T);u32 _v=(VAL);st(_t,_v);wv(V,O,K,_v);0;})
#define writeBC(T,V,K,VAL) ({volatile u16*_t=(T);u32 _v=(VAL);st(_t,_v);*(u16*)((V)+(K))=_v;0;})
i32 AnimatedTilemapWindow_UpdateState(u8 *p,u8 *v,void *a,void *b){
 struct TBC { u16 value; u16 pad; u8 flags; struct{u8 q[3];} e[0];} t;
 i32 i,h,w,y,x,mode,empty;u32 d;u16 oldY;
 u8 *q;u8 channel;i32 bit;u16*r72;u32 packed;
 switch(STATE(p)){case 0:break;
 case 1: if(B(p,13)>8){((BitsBC*)p)->state=3;}else B(p,13)++;break;
 case 2: if(!B(p,13)){((BitsBC*)p)->state=0;}else B(p,13)--;break;
 }
 q=p+16;empty=0;if(W(q,12)==(u32)(q+16))empty=1;
 if(!empty)dispatchBC(a,q,28);
 if(STATE(p)){
do{do{do{do{h=0;}while(0);}while(0);}while(0);}while(0);channel=B(p,8);i=(u32)(channel<<30)>>30; H(v,0)|=(256<<i)|8192;{u32 o2=i*2,o4=i*4;
 wo(&t.value,v,o2,8,(((u32)(H(p,8)<<23)>>30)<<2)|(((u32)(channel<<25)>>27)<<8)|64);
 wo(&t.value,v,o4,16,h);
 {struct TBC*tp=&t;u32 _v=-(i32)(oldY=H(p,2));tp->value=_v;wv(v,o4,18,_v);
 do{do{do{do{d=B(p,13);}while(0);}while(0);}while(0);}while(0);tp->flags=channel;}}
 if(d>8){
 writeBC(&t.value,v,64,(H(p,0)<<8)|(H(p,0)+H(p,4)));
 writeBC(&t.value,v,68,(oldY<<8)|(oldY+H(p,6)));
 }else{
 h=(H(p,6)*d)/9;
 y=(*(i16*)(p+2)+(*(i16*)(p+2)+H(p,6)))/2-h/2;
 w=(H(p,4)*d)/9;
 x=(*(i16*)p+(*(i16*)p+H(p,4)))/2-w/2;
 writeBC(&t.value,v,64,(x<<8)|(x+w));
 writeBC(&t.value,v,68,(y<<8)|(y+h));
 }
 {volatile u16*_t=&t.value;st(_t,63);r72=(u16*)(v+72);*r72=63;}
 {struct TBC*tp=&t;u32 _v;bit=tp->flags;bit=1<<((u32)(bit<<30)>>30);_v=63&~bit;tp->value=_v;*(u16*)(v+74)=_v;}
 mode=(u32)(H(p,10)<<17)>>24;
 if(mode==2){do{do{do{do{do{*r72|=32;}while(0);}while(0);}while(0);}while(0);}while(0);W(v,80)=bit|0x08083F40;}
 if(mode+HZ(r72)==1){q=p+44;if((i32)(-W(q,0)|W(q,0))>=0)dispatchBC(b,q,16);}
 }else{
 H(v,0)&=~(256<<((u32)(B(p,8)<<30)>>30));
 q=p+44;if((i32)(-W(q,0)|W(q,0))<0)dispatchBC(b,q,20);
 }
 if(HZ(p)){u32 a0=W(p,0),a1=W(p,4),a2=W(p,8),a3=W(p,12);W(b,0)=(u32)b;W(p,0)=a0^a1^a2^a3;}
 return STATE(p);
}
