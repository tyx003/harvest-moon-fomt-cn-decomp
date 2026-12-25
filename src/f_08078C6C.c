/* HMcn semantic names: generated ABI aliases */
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

extern void SceneContext_SetDisplayFlagAndWait(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);
extern void *SceneContext_GetDisplayRegs(void*),*SceneContext_GetTaskQueue(void*),*func_080005D4(u32);
extern u32 SceneContext_InputGetHeldKeys(void*),SceneContext_InputGetNewKeys(void*),SceneContext_InputGetRepeatKeys(void*);
extern void ScreenFade_StateConstruct(void*,void*),ScreenFade_StartTowardZero(void*,i32,i32,i32),ScreenFade_StartTowardFull(void*,i32,i32,i32);
extern void func_080793E8(void*),func_080795EC(void*),func_0807995C(void*),func_08079B28(void*),func_0807A420(void*),func_0807A534(void*),func_0807AB1C(void*,i32),SoundManager_PlaySongById(void*,i32);
extern u32 D_080E4FC0[],D_08107DAC[];
extern i32 func_0807AB98(void*);
#define W(p,n) (*(u32*)((u8*)(p)+(n)))
#define I(p,n) (*(i32*)((u8*)(p)+(n)))
#define P(p,n) (*(u8**)((u8*)(p)+(n)))
#define H(p,n) (*(u16*)((u8*)(p)+(n)))
#define S(p,n) (*(i16*)((u8*)(p)+(n)))
static inline void set790(u8 *q,u16 *tmp,u16 v,int off){*(volatile u16*)tmp=v;*(u16*)(q+off)=v;}
static inline void attach790(void *o,void **p){void *a=SceneContext_GetTaskQueue(o);((void(*)(void*,void*))P(P(a,8),16))(a,*p);}
static inline u32 busy790(void*p){u32 v=W(p,0);return ((0-v)|v)>>31;}
#define SND790(fn) {void*o_=t.obj;i32 id_=0x889;fn((u8*)o_+12,id_,1,1);}
struct T790 {u16 value;void *obj;void *tmp;u32 keys1,keys2;void **ptr;void *aux;};
struct RefPtr790 {void **ptr;void *aux;};
struct KeyBits790 {u32 :6;u32 b6:1;u32 b7:1;};
void *func_08078C6C(void *out,u8 *o){
 struct T790 t;
 struct RefPtr790 *moveRef;void **savedPtr;u16 *regTile;u32 cancel;i32 done1,done2;
 SceneContext_SetDisplayFlagAndWait(o);
 set790(SceneContext_GetDisplayRegs(o),&t.value,63,0x50);
 {u8 *p=func_080005D4(16);void *a=SceneContext_GetDisplayRegs(o);W(p,0)=0;W(p,4)=0;P(p,8)=(u8*)D_080E4FC0;ScreenFade_StateConstruct(p+12,a);t.obj=p;}
 func_080793E8(o);func_0807A420(o);
 cancel=0;
 savedPtr=&t.tmp;moveRef=(struct RefPtr790*)&t.ptr;
 outer790:
 if(I(o,0xa58)<=6){
 SceneContext_SetDisplayFlagAndWait(o);
 {u16 value=H(o,0x856);H(o,0x840)=value;H(o,0x842)=value;}W(o,0x844)=(u32)H(o,0x840)<<16;
 func_080795EC(o);SND790(ScreenFade_StartTowardZero);attach790(o,&t.obj);
 done1=0;
 phaseA790:
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 switch(W(o,0xa58)){
 default:case 0:{u8 *p=o+0x80c;i32 one=1;*p=one;W(o,0xa58)=one;}break;
 case 1:if(!busy790(t.obj))W(o,0xa58)=2;break;
 case 2:
 if((u16)SceneContext_InputGetRepeatKeys(o)&64){
 i32 v;SoundManager_PlaySongById(o+12,203);
 {u16 *p4c=&H(o,0x84c);u16 old=*p4c;if((i16)old>0){i32 nv=old-1;do{*p4c=nv;}while(0);v=nv;}else v=0;
 H(o,0x84c)=v;}
 {u16 *p4e=&H(o,0x84e);i32 sv=(i16)v;u16 cur=*p4e;i32 e;do{e=*(i16*)p4e;}while(0);if(sv<e){*p4e=cur-1;{u16 a=H(o,0x840)&0xfff0;H(o,0x842)=a;}W(o,0xa58)=3;}}
 }else if((u16)SceneContext_InputGetRepeatKeys(o)&128){
 i32 v;SoundManager_PlaySongById(o+12,203);
 if(S(o,0x84c)<S(o,0x850)-1){i32 nv=H(o,0x84c)+1;H(o,0x84c)=nv;v=nv;}else{do{v=H(o,0x850)-1;}while(0);}
 H(o,0x84c)=v;
 {i32 c=S(o,0x84c);i32 e;do{e=S(o,0x84e);}while(0);if(c-e>7){H(o,0x84e)++;{u16 a=H(o,0x840)&0xfff0;H(o,0x842)=a;}W(o,0xa58)=4;}}
 }else if((u16)SceneContext_InputGetNewKeys(o)&1){
 SoundManager_PlaySongById(o+12,197);
 {u16 v=H(o,0x840);H(o,0x856)=v;}
 {i32 off=S(o,0x84c)*2;u8 *arr=o+0x858;u16 v=*(u16*)(arr+off);i16 *p70=&S(o,0xa70);do{*p70=v;}while(0);W(o,0xa5c)=D_08107DAC[*p70];W(o,0xa58)=5;}
 }else if((u16)SceneContext_InputGetNewKeys(o)&2){
 SoundManager_PlaySongById(o+12,198);{u16 *p=&H(o,0xa70);i32 v=65535;*p=v;}W(o,0xa58)=5;
 }break;
 case 3:
 {i32*w=&I(o,0x844);i32 v;
 *w-=0x40000;if(*w<0)*w=0;
 v=((i16*)w)[1];H(o,0x840)=v;
 if(!(v&15)){func_0807995C(o);W(o,0xa58)=2;}}break;
 case 4:
 {i32 *w=&I(o,0x844);i32 max;i32 v=*w+0x40000;*w=v;do{max=I(o,0x848);}while(0);if(v>max)*w=max;}
 {i32*w=&I(o,0x844);i32 v=((i16*)w)[1];H(o,0x840)=v;
 if(!(v&15)){func_0807995C(o);W(o,0xa58)=2;}}break;
 case 5:SND790(ScreenFade_StartTowardFull);attach790(o,&t.obj);W(o,0xa58)=6;break;
 case 6:
 if(!busy790(t.obj)){if(S(o,0xa70)<0)cancel=1;else W(o,0xa58)=7;done1=1;}break;
 }
 {u8 *regs=SceneContext_GetDisplayRegs(o);regTile=&t.value;*regTile=H(o,0x840);*(u16*)((u8*)regs+0x16)=*regTile;}
 H(o,0x852)=12;
 {i32 a=S(o,0x84c)<<4;i32 b=(S(o,0x84e)<<4)-40;i32 d=a-b;H(o,0x854)=d;}
 func_0807A534(o);
 if(done1!=1)goto phaseA790;
 if(cancel)goto finish790;
 }
 SceneContext_SetDisplayFlagAndWait(o);func_08079B28(o);SND790(ScreenFade_StartTowardZero);attach790(o,&t.obj);
 done2=0;
 do{
 SceneContext_UpdateFrame(o);SceneContext_InputUpdateKeys(o);
 switch(W(o,0xa58)){
 default:case 7:{u16 *p=&H(o,0x840);u16 tmp0[1];u16 z;tmp0[0]=0;z=0;*p=z;H(o,0x842)=z;W(o,0x844)=(u32)(*p)<<16;o[0x80c]=tmp0[0];}W(o,0xa58)=8;break;
 case 8:if(!busy790(t.obj))W(o,0xa58)=9;break;
 case 9:{
 u32 pressed;u8 *kp;
 t.keys1=SceneContext_InputGetHeldKeys(o);pressed=SceneContext_InputGetNewKeys(o);
 if(pressed&3){SoundManager_PlaySongById(o+12,198);W(o,0xa58)=13;}
 else {
 u32 a=t.keys1<<25,b=t.keys1<<24;
 if((a>>31)!=(b>>31)){
 {u8 *kp0;u32 kb0;do{do{kp0=(u8*)&t.keys1;}while(0);}while(0);kb0=kp0[1]&2;kp=kp0;if(kb0){
 u32 *list=(u32*)((u8*)o+0xa60);
 u32 flag=0;
 u32 *begin,*end;do{begin=(u32*)list[0];}while(0);end=(u32*)list[1];
 if(begin==end)flag=1;
 if(!flag){
 if(pressed&0x2c0){
 u32 row=H(o,0x840)>>4;
 if(kp[0]&64){
 u32 n;do{do{do{n=row;}while(0);}while(0);}while(0);if(W(o,0x844)&0xfffff)n=row+1;
 if(n>*begin)W(o,0xa58)=10;
 }else{if(row<end[-1])W(o,0xa58)=11;}
 }
 }else goto scroll790;
 }else{
 scroll790:{
 u32 step=(kp[1]&1)?0x80000:0x40000;
 if(kp[0]&64)((u32(*)(void*,i32))func_0807AB1C)(o,-step);
 else if(kp[0]&128)((u32(*)(void*,i32))func_0807AB1C)(o,step);
 }
 }
 }
 }
 }
 break;}
 case 10:{u32 value=W(o,0x844);func_0807AB1C(o,((value-1)&0xfff00000)-value);if(!W(o,0x844)||(u8)((u32(*)(void*))func_0807AB98)(o))W(o,0xa58)=12;break;}
 case 11:{u32 value=W(o,0x844);func_0807AB1C(o,((value+0x100000)&0xfff00000)-value);if(W(o,0x844)==W(o,0x848)||(u8)func_0807AB98(o))W(o,0xa58)=12;break;}
 case 12:{t.keys2=SceneContext_InputGetHeldKeys(o);{u8 *kp2=(u8*)&t.keys2;if(!(kp2[0]&192)||!(kp2[1]&2))W(o,0xa58)=9;}}break;
 case 13:SND790(ScreenFade_StartTowardFull);attach790(o,&t.obj);W(o,0xa58)=14;break;
 case 14:if(!busy790(t.obj)){if(o[0xa56]==1)cancel=1;else W(o,0xa58)=0;done2=1;}break;
 }
 {u8 *regs=SceneContext_GetDisplayRegs(o);regTile=&t.value;*regTile=H(o,0x840);*(u16*)((u8*)regs+0x16)=*regTile;}func_0807A534(o);
 }while(done2!=1);
 finish790:
 if(cancel!=1)goto outer790;
 t.tmp=0;t.ptr=savedPtr;moveRef->aux=0;*savedPtr=0;*(void**)out=0;
 if(t.tmp)((void(*)(void*,i32))P(P(t.tmp,0),8))(t.tmp,3);
 if(t.obj)((void(*)(void*,i32))P(P(t.obj,8),12))(t.obj,3);
 return out;
}
