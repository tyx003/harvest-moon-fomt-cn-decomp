/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define SoundManager_PlayerFadeOut func_08008C00
#define SoundManager_SongStart func_08008DB0
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void SceneContext_UpdateFrame(void *);
void SceneContext_InputUpdateKeys(void *);
i32 SceneContext_InputGetHeldKeys(void *);
i32 SceneContext_InputGetNewKeys(void *);
u16 *SceneContext_GetDisplayRegs(void *);
void SoundManager_Unresolved_08008B5C(void *,i32);
void SoundManager_PlayerFadeOut(void *,i32);
void SoundManager_SongStart(i32);
void DmaTransfer_CopyMemoryDma3(u32,u32,u32);
void DmaTransfer_FillMemoryDma3(i32,u32,u32);
void func_0803CB10(void *,void *,i32);
void func_0803D014(void *,i32);
void func_08050AF4(void *);
void func_080510AC(u32,i32,i32,i32,i32,i32,i32);
void func_0805E634(void *);
void func_08077868(void *);
void func_080778E4(void *);
void func_08077A48(void *);
void func_08077BCC(void *,i32,i32);
void func_08078150(void *);
void func_080D30CC(void *,i32,void *);
void func_080D314C(void *,void *,u32);
extern u32 D_080F97CC,D_080F97D0;
typedef struct Row78 {i32 a,b,id;i16 x,y;i32 z;} Row78;
extern Row78 D_080FC7E8[];
typedef struct Packed78 {u32 id:10;u16 x:16;u16 y:16;} __attribute__((packed,aligned(2))) Packed78;
static inline void Pack78(Packed78 *dst,Row78 *row,i32 x,i32 y){dst->id=row->id;dst->x=x;dst->y=y;}
typedef struct Owner78 {void **slot;void *saved;} Owner78;
static inline void Destroy78(void *p){if(p)func_080D30CC(p,3,*(void **)(*(u8 **)p+8));}
typedef union Keys78 {u32 word;struct {u16 pad:4;u16 right:1;u16 up:1;u16 left:1;u16 down:1;u16 fast:1;u16 slow:1;} b;} Keys78;
typedef union Temp78 {u16 half;void *ptr;} Temp78;
#define SET78(r,v) ({Temp78 *tq=&loc.first; *(i16*)(r) = (*(volatile u16*)&tq->half = (v));})
static inline u16 *Set78(u16 *reg,Temp78 *tmp,i32 value){tmp->half=value;*reg=tmp->half;return reg;}
static inline Owner78 *InitOwner78(Owner78 *p,void **slot){void *v;v=*slot;p->slot=slot;p->saved=v;return p;}
static inline void *Rel78(Owner78 *p){void *v;v=p->saved;*p->slot=0;return v;}
static inline Owner78 *InitU78(Owner78 *p,void **slot){void *v;v=*slot;p->slot=slot;((Temp78*)&p->saved)->ptr=v;return p;}
static inline void *RelU78(Owner78 *p){void *v;v=((Temp78*)&p->saved)->ptr;*p->slot=0;return v;}
static inline void *Take78(void **slot){void *p; p=*slot;*slot=0;return p;}
static inline void W51334(u32 a){func_080510AC(a,19,10,11,3,0,15);}
static inline void W8058(void*o,i32 x,i32 y){func_08077BCC(o,x,y);}
static inline void WFill(i32 v,u32 d,u32 n){DmaTransfer_FillMemoryDma3(v,d,n);}
void **func_080786A0(void **out,u8 *arg){
struct {void *second;Temp78 first;Packed78 packed;u32 sound;Keys78 keys;Owner78 a,b;} loc;
Temp78 *fq;void **o2;u16 *rk;i32 one;u8 *obj,*base,*result,*it,*end;u16 *regs;Row78 *row;i32 bits,x,y,diagonal,speed;void *zero;Owner78 *a,*b;
o2=out;
obj=*(u8 **)(arg+4);
regs=SceneContext_GetDisplayRegs(obj);rk=regs;
SET78(regs,0x1c40);
base=*(u8 **)(obj+8);
if((i32)(base[0x2210]<<30)<0){u16 cv=0x1e40;regs[0]=cv;}
SET78(rk+7,0x1e40);
SET78(rk+6,0x1d40);
func_08077A48(obj);
SET78(rk+5,0x1c48);
{u32 src,size;src=D_080F97CC;size=D_080F97D0;DmaTransfer_CopyMemoryDma3(src,(MEM_VRAM + 0x8000),size);}
WFill(0,(MEM_VRAM + 0xFFE0),32);
WFill(-1,(MEM_VRAM + 0xE000),0x800);
W51334((MEM_VRAM + 0xE000));
func_0803CB10(obj+28,*(u8 **)(obj+8)+16,1);
func_0803D014(obj+28,*(i32 *)(*(u8 **)(obj+8)+8));
func_08050AF4(obj+24);
rk[4]|=0x40;
W8058(obj,0x7800,0x3200);
func_08077868(obj);a=&loc.a;b=&loc.b;fq=&loc.first;
for(;;){
SceneContext_InputUpdateKeys(obj);bits=SceneContext_InputGetNewKeys(obj);if(bits&2)break;
one=1+HZ(bits);if(({u32 rr=1; rr&=bits; rr;})){
if(*(i32 *)(obj+16)==1){
if(*(i32 *)(obj+0x94)!=40 && D_080FC7E8[*(i32 *)(obj+0x94)].id<=0x233){
SoundManager_SongStart(0xb1);SoundManager_Unresolved_08008B5C(&loc.sound,0);SoundManager_PlayerFadeOut(&loc.sound,2);
row=&D_080FC7E8[*(i32 *)(obj+0x94)];
(*(u8 **)(obj+12))[4]=1;
{u8 *dp=*(u8 **)(obj+12)+6;i32 px=row->x;i32 py=row->y;
Pack78(&loc.packed,row,px,py);
func_080D314C(dp,&loc.packed,6);}break;
}else SoundManager_SongStart(0xc7);
}else{SoundManager_SongStart(0xca);{u8 t=obj[20];t^=one;obj[20]=t;}}
}
loc.keys.word=SceneContext_InputGetHeldKeys(obj);x=0;y=0;diagonal=0;
{Keys78 kr=loc.keys;if(kr.b.down!=kr.b.left)diagonal=kr.b.up!=kr.b.right;}
speed=512;if(diagonal)speed=362;
{Keys78 *kp=&loc.keys;if(kp->b.fast)speed*=2;
if(kp->b.slow)speed/=2;
if(kp->b.down)y=speed;
if(kp->b.left)y-=speed;
if(kp->b.up)x=-speed;
if(kp->b.right)x+=speed;}
func_08077BCC(obj,x,y);
{struct {u8 *begin,*end;} *v=(void*)(obj+0x1cc);it=v->begin;end=v->end;}
while(it!=end){func_0805E634(it+8);it+=28;}
func_08078150(obj);SceneContext_UpdateFrame(obj);
}
func_080778E4(obj);
loc.first.ptr=Take78((void**)(obj+12));
a=InitOwner78(&loc.a,&loc.first.ptr);{void *w=a->saved;fq->ptr=0;loc.second=w;}zero=0;if(loc.first.ptr!=zero)Destroy78(loc.first.ptr);
InitU78(&loc.b,&loc.second);*o2=RelU78(&loc.b);Destroy78(loc.second);
return out;
}
