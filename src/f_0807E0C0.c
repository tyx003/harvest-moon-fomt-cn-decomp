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
extern i32 D_080FD810[][2];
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
extern u8 D_083ED9FC[],D_080E4FC0[],D_080FD830[],D_080FD878[],D_080FD880[],D_080FD8C8[],D_080FD8E4[],D_080FD91C[],D_080FD930[],D_080FD970[],D_080FD9B8[];
#define TBL ((ShopItem*)D_080FD810)
extern u8 *D_08118A10,*D_081189FC;
u32 func_0800B104(void*,u32);u32 func_0800B120(void*,u32);void func_0807E084(void*,u32);
void SceneContext_SetDisplayFlagAndWait(void*);void func_080C7FC4(void*);void func_0805E410(void*,void*);void func_0805E568(void*,void*,u32,u32);
void func_0805E5A4(void*,u16);void func_080D314C(void*,void*,u32);
void func_0804EB50(u32,void*,u32,u32,u32);
void func_0804E81C(void*,u32,u32,u32,u32,u32);void func_080758E4(void*,i16);void func_08075A80(void*,i16);
void *func_0800DC88(void*,u32);u32 func_0800DCC0(void*);void *func_0800DB60(void*);void func_080CA3FC(void*,void*);
void *SceneContext_GetDisplayRegs(void*);void *func_080005D4(u32);void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,u32,u32,u32);void ScreenFade_StartTowardFull(void*,u32,u32,u32);
void *SceneContext_GetTaskQueue(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);void func_080C90D0(void*);
u32 SceneContext_InputGetNewKeys(void*);u32 func_0800F75C(void*);void *func_0800C028(void*);u32 func_0800B66C(void*,u32);u32 func_0800F78C(void*,u32);u32 func_0800B6C8(void*,u32);
u32 func_0800F1E4(void*);void func_0800F1EC(void*,void*);u32 func_0800DC94(void*);void func_0804E98C(u32,void*,u32);void *func_0800DC98(void*);
u32 func_080D3330(void*);void func_080CA3B0(void*,void*);void func_08050BDC(void*,u32);void func_08050BE8(void*);void func_080CA0A4(void*,u32,u32,u32);
void func_080CA304(void*);void func_0809A6F8(void*,u32);void func_080C7F74(void*);void func_0800F390(void*,u32);u32 func_0800FD30(void*,u32,u32);void func_0800B7F4(void*,u32,u32);
void func_080CA19C(void*);void func_080C8A2C(void*,u32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SW(o) (*(u32*)(p+(o)))
#define SP(o) (*(void**)(p+(o)))
#define CUR(p) ((SW(0x2a8+SW(16)*4))[TBL])
#define shopadd(qq,nn) ({u32 *q=(qq);u32 *d;if(*q<=39){d=(u32*)((u8*)q+(*q*4+4));if(d)*d=(nn);(*q)++;}})
static inline void cat2(u8 *dst,u8 *s1,u8 *src,u32 z){u32 n,len,l0;u8 *end;l0=func_080D3330(dst);end=dst+l0;n=99-l0;if(n){len=func_080D3330(s1);if(len>n)len=n;func_080D314C(end,src,len);end[len]=z;}}
static inline void cat(u8 *dst,u8 *src){u32 n,len,l0;u8 *end;l0=func_080D3330(dst);end=dst+l0;n=99-l0;if(n){len=func_080D3330(src);if(len>n)len=n;func_080D314C(end,src,len);end[len]=0;}}
#define owncall(obj,ow) ({void *ob=(obj);void **vt=*(void***)((u8*)ob+8);((void(*)(void*,void*))vt[4])(ob,(ow));})
static inline void initdraw(ShopDraw *d){d->x=0;d->y=0;d->a=0;d->b=0;d->c=0;d->d=0;d->e=0;d->f=0;d->g=0;d->h=0;}
static inline void push16(u32 *q,ShopEntry *e){ShopEntry *d;if(*q<=39){d=(ShopEntry*)((u8*)q+(*q*16+4));if(d)*d=*e;(*q)++;}}
static inline void animinit(ShopAnim *x,void *as){func_0805E568(x,as,0,256);}
static inline ShopRes *getres(ShopAnim *a,ShopAnim *an){ShopRes tmp;ShopRes *t;void *owner;void **vt;u16 id;owner=an->owner;vt=*(void***)owner;{u32 off=a->index*4;id=*(u16*)(an->seq+off);}tmp=((ShopRes(*)(void*,u16))vt[4])(owner,id);t=&tmp;t=(ShopRes*)((u8*)t+HZ(t));func_080D314C(t,t,32);return t;}
static inline void tick(u8 *q){if(q[8])func_080CA19C(q);}
static inline void initpart(ShopPart *a){a->p=0;a->n=0;}
static inline void *getp(ShopPart *x){return x->p;}
static inline void initflag(u8 *a){*a=0;}
#define ge(a,b) ({u32 x_=(a);u8 r_=x_>=(b);r_;})
#define eq(a,b) ({u32 x_=(a);u8 r_=x_==(b);r_;})
void func_0807E0C0(u8 *p) {
 ShopEntry entry;ShopAsset asset;u16 point[2];ShopAnim anim;ShopDraw draw;struct{u8 v;struct{u8 q[3];}e[0];}flag;ShopRes res;struct{ShopOwner *o;struct{u8 q[3];}e[0];}own;ShopItem item;ShopItem *it;
 u32 *cnt,*ents;u32 row,i,done,price,total,extra,occupied,bags,count,bought;u8 *s;ShopOwner *o;ShopAnim *a;
 SceneContext_SetDisplayFlagAndWait(p);func_080C7FC4(p);shopadd((u32*)(p+0x2a4),0);shopadd((u32*)(p+0x2a4),2);
 if((u8)func_0800B104((u8*)SP(8)+84,50)&&func_0800B120((u8*)SP(8)+84,50)>49)shopadd((u32*)(p+0x2a4),1);
 if((u8)func_0800B104((u8*)SP(8)+84,51)&&func_0800B120((u8*)SP(8)+84,51)>49)shopadd((u32*)(p+0x2a4),3);
 entry.n=16;row=4;func_0805E410(&asset,D_083ED9FC);point[0]=0;point[1]=0;animinit(&anim,&asset);
 initdraw(&draw);initflag(&flag.v);
 initpart(&res.parts[0]);initpart(&res.parts[1]);initpart(&res.parts[2]);initpart(&res.parts[3]);
 i=0;
 if(i<SW(0x2a4)) do{
 cnt=(u32*)(p+0x2a4);ents=(u32*)(p+0x20);
 entry.x=row*8;{ShopItem v=(SW(0x2a8+i*4))[TBL];ShopItem *ip=(ShopItem*)((u8*)&entry+(HZ(i)+188));*ip=v;it=&item;a=&anim;func_0800DC88(&own,ip->id);}func_0805E5A4(a,(u16)func_0800DCC0(&own));res=*getres(a,&anim);
 entry.a=getp(&res.parts[1]);entry.b=getp(&res.parts[2]);
 push16(ents,&entry);
 {u8 *b=*(u8**)((u8*)SP(0x1c)+24);u8 *d=b+row*64+50;{u32 pr;do{do{do{pr=it->price;}while(0);}while(0);}while(0);func_0804EB50(pr,d,160,0,32);}}
 {u8 *d=*(u8**)((u8*)SP(0x1c)+24)+row*64+52;func_0804E81C(d,32,2,2,0,32);}row+=2;
 do{do{i++;}while(0);}while(0);
 }while(i<*cnt);
 func_080758E4(SP(0x1c),*(i16*)(p+12));func_08075A80(SP(0x1c),(row+8)*8);
 func_0807E084(p,SW(16));
 {u8 *r=SceneContext_GetDisplayRegs(p);*(u16*)&own=63;*(u16*)(r+80)=63;}
 o=func_080005D4(16);{void *r=SceneContext_GetDisplayRegs(p);o->a=0;o->b=0;o->vt=D_080E4FC0;ScreenFade_StateConstruct(&o->guard,r);}own.o=o;
 ScreenFade_StartTowardZero(&o->guard,0x889,1,1);owncall(SceneContext_GetTaskQueue(p),own.o);done=0;
 loop:
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 {ShopOwner *lo=own.o;
 if((i32)(-lo->a|lo->a)>=0){ShopRes t;
 if(done)goto out;
 switch(SW(0x708)){
 case 0:
 if(SW(20)!=SW(16))func_0807E084(p,SW(16));
 if(p[0x6a1]){
 item=CUR(p);price=item.price;extra=0;total=0;
 count=func_0800F75C((u8*)SP(8)+0x1c38);{void *c=func_0800C028((u8*)SP(8)+500);if(c)total=func_0800B66C(func_0800C028((u8*)SP(8)+500),item.id);}
 if((u8)func_0800F170((u8*)SP(8)+0x1c2c))extra=1;
 total+=count+extra;
 occupied=0;bags=0;count=func_0800F78C((u8*)SP(8)+0x1c38,item.id);
 if(func_0800C028((u8*)SP(8)+500))bags=func_0800B6C8(func_0800C028((u8*)SP(8)+500),item.id);
 if(!(u8)func_0800F170((u8*)SP(8)+0x1c2c)&&!func_0800F1E4((u8*)SP(8)+0x1c2c)){
 func_0800F1EC((u8*)&t,(u8*)SP(8)+0x1c2c);if(eq(func_0800DC94((u8*)&t),item.id))occupied=1;
 }
 func_0804E98C(count+occupied+bags,(u8*)&t,7);if(HZ(p)){if(SP(16)==(void*)&item)SW(16)=0;if(SP(20)==(void*)&item)SW(20)=0;if(SP(24)==(void*)&item)SW(24)=0;if(SP(28)==(void*)&item)SW(28)=0;if(SP(32)==(void*)&item)SW(32)=0;}
 if(ge(*(u32*)((u8*)SP(8)+0x1aa8),item.price)){
 if(total==0){func_080CA3B0(p,D_080FD830);func_08050BDC(p+0x348,121);SW(0x708)=1;}
 else{
 func_080CA0A4(p+0x684,price,total,5);SW(0x708)=3;
 func_0800DC88(((u8*)&t+16),item.id);{u8 *s0=p+0x6a4,*d;u32 z=0;*s0=z;
 {u8 *nm=func_0800DC98(((u8*)&t+16));d=(u8*)((u32)s0+HZ(s0));cat2(d,(u8*)((u32)nm+HZ(nm)),nm,z);}cat(d,D_080FD878);cat(d,D_08118A10);cat(d,(u8*)&t);cat(d,D_081189FC);}
 func_080CA3FC(p,p+0x6a4);
 }
 }else{func_080CA3B0(p,D_080FD880);func_08050BDC(p+0x348,125);SW(0x708)=1;}
 }else if((u16)SceneContext_InputGetNewKeys(p)&2){if(p[0x70c])func_080CA3B0(p,D_080FD8C8);else func_080CA3B0(p,D_080FD8E4);func_08050BDC(p+0x348,121);SW(0x708)=4;}
 SW(20)=SW(16);func_080C8A2C(p,SW(0x2a4));break;
 case 1:if(SW(0x350)==3){func_080CA3B0(p,D_080FD91C);func_08050BDC(p+0x348,121);SW(0x708)=2;}break;
 case 2:if(SW(0x350)==3){func_08050BE8(p+0x348);SW(0x708)=0;SW(20)=-1;}break;
 case 3:
 if(SceneContext_InputGetNewKeys(p)&1){
 {u8 *m=p+0x684;count=*(u32*)(m+20);bought=1;func_080CA304(m);}func_0807E084(p,SW(16));item=CUR(p);func_0809A6F8((u8*)SP(8)+0x1aa8,item.price*count);func_080C7F74(p);
 if((u8)func_0800F170((u8*)SP(8)+0x1c2c)){count--;{u8 *q=(u8*)SP(8)+0x1c2c;u8 *b=(u8*)&t;func_0800DC88(b,item.id);func_0800F390(q,({u32 w0=b[0];u32 w=b[1]<<8;u32 x;do{w|=w0;}while(0);x=b[2]<<16;do{x|=w;}while(0);x;}));}bought=0;}
 if(count){u32 got=func_0800FD30((u8*)SP(8)+0x1c38,item.id,count);if(count>got)bought=0;if(got){func_0800B7F4(func_0800C028((u8*)SP(8)+500),item.id,got);if(bought)func_080CA3B0(p,D_080FD930);else func_080CA3B0(p,D_080FD970);func_08050BDC(p+0x348,121);goto msgdone;}}
 func_080CA3B0(p,D_080FD9B8);func_08050BDC(p+0x348,122);
 msgdone:
 SW(0x708)=1;p[0x70c]=1;
 }else if((u16)SceneContext_InputGetNewKeys(p)&2){func_080CA304(p+0x684);func_0807E084(p,SW(16));SW(0x708)=0;}
 else tick(p+0x684);break;
 case 4:if(SW(0x350)==3){ShopOwner *w=own.o;if(((u32)(-w->a|w->a)>>31)==0){SW(0x708)=0;done=1;{u32 k=0x889;ScreenFade_StartTowardFull(&w->guard,k,1,1);}owncall(SceneContext_GetTaskQueue(p),own.o);}}break;
 }
 }
 }
 func_080C90D0(p);
 goto loop;
 out:
 {ShopOwner *x=own.o;((void(*)(void*,u32))(*(void***) ((u8*)x+8))[3])(x,3);}
 *(void**)&asset=D_080E4E68;
}
