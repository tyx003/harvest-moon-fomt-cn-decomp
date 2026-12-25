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
#undef EC
extern u8 D_080E4E68[];
i32 func_0800F170();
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
typedef struct {u32 id,price;} ShopItem;
typedef struct {u32 a,b;void *vt;void *guard;} ShopOwner;
extern u8 D_083ED9FC[],D_080E4FC0[],D_080FD5F0[],D_080FD620[],D_080FD748[],D_080FD798[],D_080FD7F4[];
extern u8 D_080FD708[];
#define TBL ((ShopItem*)D_080FD708)
extern u8 *D_08118A10,*D_081189FC;
void SceneContext_SetDisplayFlagAndWait(void*);void func_080C7FC4(void*);void func_0805E410(void*,void*);void *func_0805E568(void*,void*,i32,i32);
void func_0805E5A4(void*,u16);void func_080D314C(void*,void*,u32);
void func_0804EB50(i32,void*,i32,i32,i32);
void func_0804E81C(void*,i32,i32,i32,i32,i32);
void func_0800DC88(void*,i32);u16 func_0800DCC0(void*);void func_080CA3FC(void*,void*);
void *SceneContext_GetDisplayRegs(void*);void *func_080005D4(u32);void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,i32,i32,i32);void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void *SceneContext_GetTaskQueue(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);void func_080C90D0(void*);
i32 SceneContext_InputGetNewKeys(void*);i32 func_0800F75C(void*);void *func_0800C028(void*);i32 func_0800B66C(void*,i32);i32 func_0800F78C(void*,i32);i32 func_0800B6C8(void*,i32);
i32 func_0800F1E4(void*);void func_0800F1EC(void*,void*);i32 func_0800DC94(void*);void func_0804E98C(i32,void*,i32);u8 *func_0800DC98(void*);
u32 func_080D3330(void*);void func_080CA3B0(void*,void*);void func_08050BDC(void*,i32);void func_080CA0A4(void*,i32,i32,i32);
void func_0809A6F8(void*,i32);void func_080A048C(void*,u32);void func_080C7F74(void*);void func_0800F390(void*,i32);u32 func_0800FD30(void*,i32,u32);void func_0800B7F4(void*,i32,u32);
void func_080CA19C(void*);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SW(o) (*(u32*)(p+(o)))
#define SP(o) (*(void**)(p+(o)))
static inline void cat2(u8 *dst,u8 *s1,u8 *src,u32 z){u32 n,len,l0;u8 *end;l0=func_080D3330(dst);end=dst+l0;n=99-l0;if(n){len=func_080D3330(s1);if(len>n)len=n;func_080D314C(end,src,len);end[len]=z;}}
static inline void cat(u8 *dst,u8 *src){u32 n,len,l0;u8 *end;l0=func_080D3330(dst);end=dst+l0;n=99-l0;if(n){len=func_080D3330(src);if(len>n)len=n;func_080D314C(end,src,len);end[len]=0;}}
#define owncall(obj,ow) ({void *ob=(obj);void **vt=*(void***)((u8*)ob+8);((void(*)(void*,void*))vt[4])(ob,(ow));})
static inline void initdraw(ShopDraw *d){d->x=0;d->y=0;d->a=0;d->b=0;d->c=0;d->d=0;d->e=0;d->f=0;d->g=0;d->h=0;}
static inline void push16(u32 *q,ShopEntry *e){ShopEntry *d;if(*q<=39){d=(ShopEntry*)((u8*)q+(*q*16+4));if(d)*d=*e;(*q)++;}}
static inline void animinit(ShopAnim *x,void *as){func_0805E568(x,as,0,256);}
static inline ShopRes *getres(ShopAnim *a,ShopAnim *an){ShopRes tmp;ShopRes *t;void *owner;void **vt;u16 id;owner=an->owner;vt=*(void***)owner;{u32 off=a->index*4;id=*(u16*)(an->seq+off);}tmp=((ShopRes(*)(void*,u16))vt[4])(owner,id);t=&tmp;t=(ShopRes*)((u8*)t+HZ(t));func_080D314C(t,t,32);return t;}
static inline ShopRes *getres2(ShopRes *tmp,ShopAnim *a,ShopAnim *an){ShopRes *t;void *owner;void **vt;u16 id;owner=an->owner;vt=*(void***)owner;{u32 off=a->index*4;id=*(u16*)(an->seq+off);}*tmp=((ShopRes(*)(void*,u16))vt[4])(owner,id);t=tmp;t=(ShopRes*)((u8*)t+HZ(t));func_080D314C(t,t,32);return t;}
#define getres3(dst,a,an) ({void *owner=(an)->owner;void **vt=*(void***)owner;u16 id;ShopRes *t;{u32 off=(a)->index*4;id=*(u16*)(*(u8**)((u8*)&(an)->seq+HZ(owner))+off);}((void(*)(ShopRes*,void*,u16))vt[4])((ShopRes*)((u8*)&entry+(HZ(id)+156)),owner,id);t=&dst;func_080D314C(t,t,32);t;})
static inline void tick(u8 *q){if(q[8])func_080CA19C(q);}
static inline void initpart(ShopPart *a){a->p=0;a->n=0;}
static inline void *getp(ShopPart *x){return x->p;}
static inline void initflag(u8 *a){*a=0;}
#define eq(a,b) ({u32 x_=(a);u8 r_=x_==(b);r_;})
void func_0807D9A4(u8 *p) {
 ShopEntry entry;ShopAsset asset;u16 point[2];ShopAnim anim;ShopDraw draw;struct{u8 v;struct{u8 q[3];}e[0];}flag;ShopRes res;union{struct{ShopOwner *o;ShopRes t;}f;u8 bytes[36];}own;ShopItem item;ShopItem *it,*ia;
 u32 *st,price,k1,k5,kc;u32 got,row,done,count,extra,bag,held,quantity,one;ShopOwner *o,*lo;ShopAnim *a;ShopOwner **po;
 SceneContext_SetDisplayFlagAndWait(p);func_080C7FC4(p);
 entry.n=16;row=4;func_0805E410(&asset,D_083ED9FC);point[0]=0;point[1]=0;animinit(&anim,&asset);
 initdraw(&draw);initflag(&flag.v);
 initpart(&res.parts[0]);initpart(&res.parts[1]);initpart(&res.parts[2]);initpart(&res.parts[3]);
 entry.x=row*8;{ShopItem v=TBL[SW(0x6a4)];ShopItem *ip;ia=&item;ip=ia;*ip=v;func_0800DC88(&own,ip->id);}{u16 img=func_0800DCC0(&own);a=&anim;func_0805E5A4(a,img);}res=*getres3(own.f.t,a,&anim);
 entry.a=getp(&res.parts[1]);entry.b=getp(&res.parts[2]);
 {u32 *q=(u32*)(p+0x20);ShopEntry *d;u32 n=*q;it=&item;if(n<=39){d=(ShopEntry*)((u8*)q+(*q*16+4));if(d)*d=entry;(*q)++;}}
 {u8 *b=*(u8**)((u8*)SP(0x1c)+24);u8 *d=b+row*64+50;{u32 pr;do{do{do{pr=it->price;}while(0);}while(0);}while(0);func_0804EB50(pr,d,160,0,32);}}
 {u8 *d=*(u8**)((u8*)SP(0x1c)+24)+row*64+52;func_0804E81C(d,32,2,2,0,32);}
 {u8 *r=SceneContext_GetDisplayRegs(p);*(u16*)&own=63;*(u16*)(r+80)=63;}
 o=func_080005D4(16);{void *r=SceneContext_GetDisplayRegs(p);o->a=0;o->b=0;o->vt=D_080E4FC0;ScreenFade_StateConstruct(&o->guard,r);}own.f.o=o;
 ScreenFade_StartTowardZero(&o->guard,0x889,1,1);owncall(SceneContext_GetTaskQueue(p),own.f.o);done=0;
 {
 {ShopItem v2=TBL[SW(0x6a4)];*(ShopItem*)((u8*)&entry+(HZ(o)+188))=v2;}price=it->price;if(HZ(price))extra=1;extra=0;bag=0;
 count=func_0800F75C((u8*)SP(8)+0x1c38);
 {u8 *sv=SP(8);k5=500+(((u32)count<<6)&16);{void *c=func_0800C028(sv+k5);if(c)bag=func_0800B66C(func_0800C028((u8*)SP(8)+k5),it->id);}
 }{u8 *s2=SP(8);kc=0x1c2c+HZ(count);if((u8)func_0800F170(s2+kc))extra=1;}
 {u32 tot=count+extra+bag;func_080CA0A4(p+0x684,price,tot,5);}
 held=0;bag=0;count=func_0800F78C((u8*)SP(8)+0x1c38,it->id);
 if(func_0800C028((u8*)SP(8)+k5))bag=func_0800B6C8(func_0800C028((u8*)SP(8)+k5),it->id);
 if(!(u8)func_0800F170((u8*)SP(8)+kc)&&!func_0800F1E4((u8*)SP(8)+kc)){
 func_0800F1EC((u8*)&own.f.t,(u8*)SP(8)+kc);if(eq(func_0800DC94((u8*)&own.f.t),it->id))held=1;
 }
 func_0804E98C(count+held+bag+HZ(k5),(u8*)&own.f.t,7);
 {u32 z=0;func_0800DC88((own.bytes+20),it->id);{u8 *s0=p+0x6a8,*d;*s0=z;
 {u8 *nm=func_0800DC98((own.bytes+20));d=(u8*)((u32)s0+HZ(s0));cat2(d,(u8*)((u32)nm+HZ(nm)),nm,z);}cat(d,D_080FD5F0);cat(d,D_08118A10);cat(d,(u8*)&own.f.t);cat(d,D_081189FC);}}
 func_080CA3FC(p,p+0x6a8);
 }
 po=&own.f.o;k1=1;
 loop:
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 lo=*po;
 if((i32)(-lo->a|lo->a)>=0){
 if(done)goto out;
 st=(u32*)(p+0x70c);switch((i32)*st){
 case 0:
 if((u8)SceneContext_InputGetNewKeys(p)&1){
 {u8 *m=p+0x684;quantity=*(u32*)(m+20);one=1;}
 func_080A048C((u8*)SP(8)+0x1cd4,quantity);func_0809A6F8((u8*)SP(8)+0x1aa8,it->price*quantity);func_080C7F74(p);
 if(extra){quantity-=extra;{u8 *q=(u8*)SP(8)+0x1c2c;u8 *b=own.bytes+24;func_0800DC88(b,it->id);func_0800F390(q,({u32 w0=b[0];u32 w=b[1]<<8;u32 x;do{w|=w0;}while(0);x=b[2]<<16;do{x|=w;}while(0);x;}));}one=0;}
 if(quantity){{u32 z=HZ(quantity);if(z){*st=k1;}}got=func_0800FD30((u8*)SP(8)+0x1c38,it->id,quantity);if(quantity>got)one=0;if(got)goto purchased;}
 func_080CA3B0(p+HZ(p),D_080FD620);func_08050BDC(p+0x348,68);*st=k1;break;
 purchased:
 func_0800B7F4(func_0800C028((u8*)SP(8)+500),it->id,got);if(one)func_080CA3B0(p+HZ(p),D_080FD748);else func_080CA3B0(p+HZ(p),D_080FD798);func_08050BDC(p+0x348,68);SW(0x70c)=k1;
 }else if((u16)SceneContext_InputGetNewKeys(p)&2){func_080CA3B0(p+HZ(p),D_080FD7F4);func_08050BDC(p+0x348,70);*st=k1;}
 else tick(p+0x684);
 break;
 case 2:break;
 case 1:if(SW(0x350)==3){*st=2;done=1;ScreenFade_StartTowardFull(&lo->guard,0x889,1,1);owncall(SceneContext_GetTaskQueue(p),*po);}break;
 }
 }
 func_080C90D0(p);
 goto loop;
 out:
 ((void(*)(void*,u32))(*(void***)((u8*)lo+8))[3])(lo,3);
 *(void**)&asset=D_080E4E68;
}
