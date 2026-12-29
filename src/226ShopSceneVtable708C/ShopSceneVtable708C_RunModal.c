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
void func_0807EA7C(void *, i32);
#undef EC
extern u8 D_080E4E68[];
extern i32 D_080FDA54[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {void *p;u16 n,pad;} ShopPart;
typedef struct {ShopPart parts[4];} ShopRes;
typedef struct {u8 bytes[48];} ShopAsset;
typedef struct {void *owner;u8 *seq;u32 x;u16 index;u8 pad[6];} ShopAnim;
typedef struct {u16 x,y,a,b,c;u32 d;u8 e,f;u32 g;u8 h;} ShopDraw;
typedef struct {u16 x,y;u32 n;void *a,*b;} ShopEntry;
typedef struct {u32 id,price,x8,mode,a,b,c;} ShopItem;
typedef struct {u32 a,b;void *vt;void *guard;} ShopOwner;
extern u8 D_083ED9FC[],D_080E4FC0[],D_080FDB50[],D_080FDB74[],D_080FDBAC[];
#define TBL ((ShopItem*)D_080FDA54)
void SceneContext_SetDisplayFlagAndWait(void*);void func_080C7FC4(void*);void func_0805E410(void*,void*);void func_0805E568(void*,void*,u32,u32);
void func_0805E5A4(void*,u32);void func_080D314C(void*,void*,u32);
void func_0804EB50(u32,void*,u32,u32,u32);
void func_0804E81C(void*,u32,u32,u32,u32,u32);void func_080758E4(void*,i16);void func_08075A80(void*,i16);
void *func_0800DC88(void*,u32);u16 func_0800DCC0(void*);
void *SceneContext_GetDisplayRegs(void*);void *func_080005D4(u32);void func_08000608(void*);void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,u32,u32,u32);void ScreenFade_StartTowardFull(void*,u32,u32,u32);
void *SceneContext_GetTaskQueue(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);void func_080C90D0(void*);
u32 SceneContext_InputGetNewKeys(void*);
void func_080CA3B0(void*,void*);void func_08050BDC(void*,u32);void func_08050BE8(void*);
void func_0809A6F8(void*,u32);void func_080C7F74(void*);void func_080C8A2C(void*,u32);
void func_0800F4F0(void*,u16);void func_0800E9C4(void*,u32);void func_0800EA48(void*,u32);void func_080A0454(void*,u32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SW(o) (*(u32*)(p+(o)))
#define SP(o) (*(void**)(p+(o)))
#define shopadd(qq,nn) ({u32 *q=(qq);u32 *d;if(*q<=39){d=(u32*)((u8*)q+(*q*4+4));if(d)*d=(nn);(*q)++;}})
#define owncall(obj,ow) ({void *ob=(obj);void **vt=*(void***)((u8*)ob+8);((void(*)(void*,void*))vt[4])(ob,(ow));})
static inline void initdraw(ShopDraw *d){d->x=0;d->y=0;d->a=0;d->b=0;d->c=0;d->d=0;d->e=0;d->f=0;d->g=0;d->h=0;}
static inline void push16(u32 *q,ShopEntry *e){ShopEntry *d;if(*q<=39){d=(ShopEntry*)((u8*)q+(*q*16+4));if(d)*d=*e;(*q)++;}}
static inline void animinit(ShopAnim *x,void *as){func_0805E568(x,as,0,256);}
void func_080D30D0(void*,void*,u16,void*);
static inline ShopRes *getres2(ShopAnim *a,ShopAnim *an,u8 *bs,const u32 g){ShopRes *t;void *owner;void **vt;u16 id;owner=an->owner;vt=*(void***)owner;{u32 off=a->index*4;id=*(u16*)(an->seq+off);}func_080D30D0(bs+(((u32)owner>>31>>1)+184),owner,id,vt[4]);t=(ShopRes*)(bs+(((u32)g>>31>>1)+184));func_080D314C(t,t,32);return t;}
#define push16h(pp,hz,e) ({u32 *q=(u32*)((pp)+((hz)+32));ShopEntry *d;if(*(u32*)((pp)+32)<=39){d=(ShopEntry*)((u8*)q+(*(u32*)((pp)+32)*16+4));if(d)*d=*(e);(*(u32*)((pp)+32))++;}})
static inline ShopRes *getres(ShopAnim *a,ShopAnim *an){ShopRes tmp;ShopRes *t;void *owner;void **vt;u16 id;owner=an->owner;vt=*(void***)owner;{u32 off=a->index*4;id=*(u16*)(an->seq+off);}tmp=((ShopRes(*)(void*,u16))vt[4])(owner,id);t=&tmp;t=(ShopRes*)((u8*)t+HZ(t));func_080D314C(t,t,32);return t;}
static inline void initpart(ShopPart *a){a->p=0;a->n=0;}
static inline void *getp(ShopPart *x){return x->p;}
static inline void initflag(u8 *a){*a=0;}
#define ge(a,b) ({u32 x_=(a);u8 r_=x_>=(b);r_;})
void func_0807EAF8(u8 *p) {
 ShopEntry entry;ShopItem item;ShopAsset asset;u16 point[2];ShopAnim anim;ShopDraw draw;struct{u8 v;struct{u8 q[3];}e[0];}flag;ShopRes res;struct{ShopOwner *o;struct{u8 q[3];}e[0];}own;ShopRes tmp;ShopItem *it,*ip;
 u32 row;u32 *cnt;ShopAnim *a;u32 done;u32 *list;u32 i,idx,seq;ShopOwner *o,*lo;ShopItem *ii;u32 one;u32 d1,d2;u32 *lp;
 one=1;SceneContext_SetDisplayFlagAndWait(p);func_080C7FC4(p);shopadd((u32*)(p+0x2a4),0);
 if(((u32)((u8*)SP(8))[18]<<27>>27)<=17){
  shopadd((u32*)(p+0x2a4),1);shopadd((u32*)(p+0x2a4),2);shopadd((u32*)(p+0x2a4),3);shopadd((u32*)(p+0x2a4),4);shopadd((u32*)(p+0x2a4),5);
 }else{
  shopadd((u32*)(p+0x2a4),6);shopadd((u32*)(p+0x2a4),7);shopadd((u32*)(p+0x2a4),8);
 }
 entry.n=16;row=4;func_0805E410(&asset,D_083ED9FC);point[0]=0;point[1]=0;animinit(&anim,&asset);
 initdraw(&draw);initflag(&flag.v);
 initpart(&res.parts[0]);initpart(&res.parts[1]);initpart(&res.parts[2]);initpart(&res.parts[3]);
 i=0;
 if(i<SW(0x2a4)){ip=&item; do{
  cnt=(u32*)(p+0x2a4);
  entry.x=row*8;lp=(u32*)(p+(0x2a8+i*4));*ip=(*lp)[TBL];it=&item;
  if(({u32 m_;do{m_=ip->mode;}while(0);m_;})==0){func_0800DC88(&own,item.id);seq=func_0800DCC0(&own);}else seq=item.id;
  a=&anim;d1=row^i;d2=d1^seq;d1=d2^row;d2=d1^i;func_0805E5A4(a,seq);res=*getres2(a,&anim,(u8*)&entry,row);
  entry.a=getp(&res.parts[1]);entry.b=getp(&res.parts[2]);
  push16h(p,(row>>31>>1),&entry);
  {u8 *b=*(u8**)((u8*)SP(0x1c)+24);u8 *d=b+row*64+50;func_0804EB50(it->price,d,160,0,32);}
  {u8 *d=*(u8**)((u8*)SP(0x1c)+24)+row*64+52;func_0804E81C(d,32,2,2,0,32);}d1=(u32)lp^row;d2=d1^i;d1=d2^row;row+=2;
  do{i++;}while(0);
 }while(i<*cnt);}
 func_080758E4(SP(0x1c),*(i16*)(p+12));func_08075A80(SP(0x1c),(row+8)*8);
 func_0807EA7C(p,SW(16));
 {u8 *r=SceneContext_GetDisplayRegs(p);*(u16*)&own=63;*(u16*)(r+80)=63;}
 o=func_080005D4(16);{void *r=SceneContext_GetDisplayRegs(p);o->a=0;o->b=0;o->vt=D_080E4FC0;ScreenFade_StateConstruct(&o->guard,r);}own.o=o;
 ScreenFade_StartTowardZero(&o->guard,0x889,1,1);owncall(SceneContext_GetTaskQueue(p),own.o);done=0;
 for(;;){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 {lo=own.o;list=(u32*)(p+0x2a4);
 if((i32)(-lo->a|lo->a)>=0){
 if(done)goto out;
 switch((i32)SW(0x6a4)){
 case 0:
  if(SW(20)!=SW(16))func_0807EA7C(p,SW(16));
  if(p[0x6a1]){
   {ii=&item;*ii=(*(u32*)((u8*)list+((SW(16)*4+4)|HZ(list))))[TBL];
   if(ge(*(u32*)((u8*)SP(8)+0x1aa8),({u32 pr=ii->price;it=ii;pr;}))){
    u32 *w;u32 **slot;
    SW(0x6a4)=2;
    w=func_080005D4(16);slot=(u32**)(p+0x6ac);if(w!=*slot)func_08000608(*slot);*slot=w;
    {u32 sq;if(it->mode==0){func_0800DC88(&tmp,item.id);sq=func_0800DCC0(&tmp);}else sq=item.id;
    *w=sq;}
    {u32 *w1=*(u32**)(p+0x6ac);w1[1]=it->c;
    func_0800F4F0((u8*)SP(8)+0x1c2c,*(u16*)w1);}
    func_0800E9C4((u8*)SP(8)+0x1bd8,it->a);
    func_0800EA48((u8*)SP(8)+0x1bd8,it->b);
    {u32 *w2=*(u32**)(p+0x6ac);w2[2]=it->a;w2[3]=it->b;}
   }else{func_080CA3B0(p,D_080FDB50);func_08050BDC(p+0x348,0x55);SW(0x6a4)=one;}}
  }else if((u16)SceneContext_InputGetNewKeys(p)&2){func_080CA3B0(p,D_080FDB74);func_08050BDC(p+0x348,0x53);SW(0x6a4)=3;}
  SW(20)=SW(16);func_080C8A2C(p,*list);break;
 case 1:
  if(SW(0x350)==3){if(p[0x6a8])SW(0x6a4)=SW(0x350);else{func_08050BE8(p+0x348);SW(0x6a4)=done;SW(20)=-1;}}
  break;
 case 2:
  ii=&item;it=ii;do{do{idx=(*(u32*)((u8*)list+((SW(16)*4+4)|HZ(list))));}while(0);}while(0);*it=idx[TBL];
  if(idx)func_080A0454((u8*)SP(8)+0x1cd4,1);
  func_0809A6F8((u8*)SP(8)+0x1aa8,it->price);p[0x6a8]=one;func_080C7F74(p);
  func_080CA3B0(p,D_080FDBAC);func_08050BDC(p+0x348,0x54);SW(0x6a4)=1;break;
 case 3:
  if(SW(0x350)==3){done=1;ScreenFade_StartTowardFull(&lo->guard,0x889,1,1);owncall(SceneContext_GetTaskQueue(p),own.o);}
  break;
 }
 }
 }
 func_080C90D0(p);
 }
 out:
 {ShopOwner *x=lo;((void(*)(void*,u32))(*(void***) ((u8*)x+8))[3])(x,3);}
 *(void**)&asset=D_080E4E68;
}
