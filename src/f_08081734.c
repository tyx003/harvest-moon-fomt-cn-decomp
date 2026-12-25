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
void func_080816B8(void *, i32);
#undef EC
extern u8 D_080E4E68[];
extern i32 D_080FE414[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 words[8];} FontFrame;
typedef struct {u32 id,cost,value; i32 mode,a,b,c;} ShopRecord;
typedef struct {i16 y,pad;i32 width,a,b;} ShopRow;
typedef struct {i32 v;u16 h;} MetricPair;
typedef struct {MetricPair m[4];} ShopRes;
typedef struct {u8 b[48];} ShopAsset;
typedef struct {u16 a,b,c,d,e;u32 f;u8 g,h;u32 i;u8 j;} RenderStyle;
typedef struct {void **obj;u8 *array;u32 x;u16 index;u8 rest[6];} ShopFont;
void SceneContext_SetDisplayFlagAndWait(void*);void func_080C7FC4(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);
i32 SceneContext_InputGetNewKeys(void*);void *SceneContext_GetDisplayRegs(void*);void *SceneContext_GetTaskQueue(void*);
void *func_080005D4(i32);void func_08000608(void*);
void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,i32,i32,i32);void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_0800DC88(void*,i32);u16 func_0800DCC0(void*);
void func_0800F4F0(void*,u16);void func_0800E9C4(void*,i32);void func_0800EA48(void*,i32);
void func_0804E81C(void*,i32,i32,i32,i32,i32);
void func_0804EB50(u32,void*,i32,i32,i32);
void func_0805E410(void*,void*);void *func_0805E568(void*,void*,i32,i32);void func_0805E5A4(void*,i32);
void func_080758E4(void*,i16);void func_08075A80(void*,i16);
void func_0809A6F8(void*,u32);void func_080C7F74(void*);void func_080C8A2C(void*,i32);void func_080C90D0(void*);
void func_080CA3B0(void*,void*);void func_08050BDC(void*,i32);void func_08050BE8(void*);
void func_080D3368(void*,i32,void*);void func_080D314C(void*,void*,i32);
extern u8 D_080E4FC0[],D_080FE4A0[],D_080FE4B8[],D_080FE4F4[],D_083ED9FC[];
static inline FontFrame *getres(ShopFont *a,ShopFont *an){FontFrame tmp;u8 *t;void **owner;u8 *vt;u16 id;owner=an->obj;vt=*(u8**)owner;{u32 off=a->index*4;id=*(u16*)(an->array+off);}tmp=((FontFrame (*)(void*,u16))(*(void**)(vt+16)))(owner,id);t=(u8*)&tmp;t=t+((((u32)t)>>16)>>16);func_080D314C(t,t,32);return (FontFrame*)t;}
static inline void animinit(ShopFont *x,void *as){func_0805E568(x,as,0,256);}
static inline void SubmitTask(void *q, u32 *task){((void (*)(void*,u32))(*(void**)(*(u8**)((u8*)q+8)+16)))(q,*task);}
static inline void initdraw(RenderStyle*p){p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;p->i=0;p->j=0;}
static inline void initpart(MetricPair*p,u32 z){p->v=z;p->h=z;}
static inline i32 getp(MetricPair*x){return x->v;}
static inline void initflag(u8 *a){*a=0;}
static inline void ShopAdd(u32 value,u32 *v){u32 *dst;if(v[0]<=39){dst=(u32*)((u8*)v+(v[0]*4+4));if(dst)*dst=value;v[0]++;}}
static inline void ShopAddRow(u32 *v,ShopRow *row){ShopRow *dst;if(v[0]<=39){dst=(ShopRow*)((u8*)v+(v[0]*16+4));if(dst)*dst=*row;v[0]++;}}
#define W(off) (*(i32*)(p+(off)))
#define P(off) (*(u8**)(p+(off)))
static inline u32 ShopGet(u32 *v,i32 i){u32 off=i*4+4;return *(u32*)((u8*)v+off);}
#define CURRENT(lp) (*(ShopRecord*)(D_080FE414+ShopGet((lp),W(16))*7))
void func_08081734(u8*p){
ShopRow row;ShopRecord record;ShopAsset asset;u16 point[2];ShopFont font;RenderStyle style;struct{u8 v;struct{u8 q[3];}e[0];}flag;ShopRes res;struct{u32 o;struct{u8 q[3];}e[0];}own;
i32 y;u32 i;ShopRecord *rec;u32 *list;u32 *ownerSlot;
u32 *box;void *obj;
u8 *allocated;u8 **purchase;
ShopFont *fontptr;i32 done; i32 *state;u32 enough;u8 *owner;
SceneContext_SetDisplayFlagAndWait(p);func_080C7FC4(p);
ShopAdd(0,(u32*)(p+0x2a4));ShopAdd(1,(u32*)(p+0x2a4));ShopAdd(2,(u32*)(p+0x2a4));ShopAdd(3,(u32*)(p+0x2a4));ShopAdd(4,(u32*)(p+0x2a4));
row.width=16;y=4;
func_0805E410(&asset,D_083ED9FC);
point[0]=0;point[1]=0;
animinit(&font,&asset);
initdraw(&style);
initflag(&flag.v);
{u32 z=0;initpart(&res.m[0],z);initpart(&res.m[1],z);initpart(&res.m[2],z);initpart(&res.m[3],z);}
i=0;{u32 n=*(u32*)(p+0x2a4);ownerSlot=&own.o;if(i<n) do{
u32 seq;ShopRecord *rc;
do{rc=&record;}while(0);list=(u32*)(p+0x2a4);
row.y=y*8;
*rc=*(ShopRecord*)(D_080FE414+(*(u32*)(p+0x2a8+i*4))*7);
rec=&record;fontptr=&font;
if(rc->mode==0){func_0800DC88(ownerSlot,record.id);seq=(u16)func_0800DCC0(ownerSlot);}
else seq=record.id;
func_0805E5A4(fontptr,seq);
res=*(ShopRes*)getres(fontptr,&font);
row.a=getp(&res.m[1]);row.b=getp(&res.m[2]);
ShopAddRow((u32*)(p+32),&row);
{u8 *b24=*(u8**)(P(28)+24); u8 *dst=b24+y*64+50;func_0804EB50(rec->cost,dst,160,0,32);}
func_0804E81C(*(u8**)(P(28)+24)+y*64+52,32,2,2,0,32);
y+=2;i++;
}while(i<*list);}
func_080758E4(P(28),*(i16*)(p+12));
func_08075A80(P(28),(y+8)*8);
func_080816B8(p,W(16));
{u8 *r=SceneContext_GetDisplayRegs(p);do{*(u16*)ownerSlot=63;}while(0);*(u16*)(r+80)=63;}
box=func_080005D4(16);{void *r=SceneContext_GetDisplayRegs(p);
box[0]=0;box[1]=0;box[2]=(u32)D_080E4FC0;
ScreenFade_StateConstruct(box+3,r);}*ownerSlot=(u32)box;
ScreenFade_StartTowardZero(box+3,0x889,1,1);
SubmitTask(SceneContext_GetTaskQueue(p),ownerSlot);
done=0;
{u32 one=1;u32 *ownerSlot2=ownerSlot;u32 *list2;do{do{do{do{do{list2=(u32*)(p+0x2a4);}while(0);}while(0);}while(0);}while(0);}while(0); do{do{do{do{do{do{do{do{do{do{do{purchase=(u8**)(p+0x6ac);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
for(;;){
SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
owner=(u8*)*ownerSlot2;
if((i32)((-*(u32*)owner)|*(u32*)owner)<0)goto tick;
if(done)goto finish;
do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{state=(i32*)(p+0x6a4);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
switch(*state){
case 0:
if(W(20)!=W(16))func_080816B8(p,W(16));
if(p[0x6a1]){
ShopRecord *t=(ShopRecord*)((u8*)&row+(16+(((u32)(u16)(u32)list2)>>16)));
{u32 idx=ShopGet(list2,W(16));do{do{do{*t=*(ShopRecord*)(D_080FE414+idx*7);}while(0);}while(0);}while(0);}
{u32 gold=*(u32*)(P(8)+0x1aa8);enough=0;{u32 cost;do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{cost=t->cost;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);rec=t;if(gold>=cost)enough=1;}}
if(enough){
do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{*state=2;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
allocated=func_080005D4(16);
{u8 **purch0=(u8**)(p+0x6ac); if(allocated!=*purch0)func_08000608(*purch0); *purch0=allocated;}
if(rec->mode==0){FontFrame tt;func_0800DC88(&tt,record.id);*(u32*)allocated=(u16)func_0800DCC0(&tt);}else *(u32*)allocated=record.id;
*(u32*)(*purchase+4)=rec->c;
func_0800F4F0(P(8)+0x1c2c,*(u16*)*purchase);
func_0800E9C4(P(8)+0x1bd8,rec->a);
func_0800EA48(P(8)+0x1bd8,rec->b);
*(u32*)(*purchase+8)=rec->a;*(u32*)(*purchase+12)=rec->b;
}else{
func_080CA3B0(p,D_080FE4A0);func_08050BDC(p+0x348,0x9d);*state=one;
}
}else if((u16)SceneContext_InputGetNewKeys(p)&2){
func_080CA3B0(p,D_080FE4B8);func_08050BDC(p+0x348,0x99);*state=3;
}
W(20)=W(16);do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{func_080C8A2C(p,*list2);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);break;
case 1:
if(W(0x350)==3){if(p[0x6a8])*state=3;else{func_08050BE8(p+0x348);*state=done;W(20)=-1;}}break;
case 2:{
ShopRecord *rec2=&record;
*rec2=CURRENT(list2);
do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{func_0809A6F8(P(8)+0x1aa8,rec2->cost);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
p[0x6a8]=one;func_080C7F74(p);func_080CA3B0(p,D_080FE4F4);func_08050BDC(p+0x348,0x9a);*state=one;}break;
case 3:
if(W(0x350)==3){done=one;ScreenFade_StartTowardFull(owner+12,0x889,one,1);SubmitTask(SceneContext_GetTaskQueue(p),ownerSlot2);}break;
}
tick:func_080C90D0(p);}
}
finish:
((void (*)(void*,i32))(*(void**)(*(u8**)(owner+8)+12)))(owner,3);
*(u32*)&asset=(u32)D_080E4E68;
}
