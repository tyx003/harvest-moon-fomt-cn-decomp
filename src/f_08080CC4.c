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
void func_08080C80(i32, i32);
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 id,price;} ShopItem;
typedef struct {u32 a,b;void *vt;void *guard;} ShopOwner;
extern ShopItem D_080FE184[];
extern u8 D_080E4FC0[],D_080FE228[],D_080FE240[],D_080FE278[],D_080FE280[],D_080FE2C0[],D_080FE310[],D_080FE328[],D_080FE37C[];
extern u8 *D_08118A10,*D_081189FC;
void SceneContext_SetDisplayFlagAndWait(void*);void func_080C7FC4(void*);void func_080809E0(void*);
void *SceneContext_GetDisplayRegs(void*);void *func_080005D4(u32);void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,u32,u32,u32);void ScreenFade_StartTowardFull(void*,u32,u32,u32);
void *SceneContext_GetTaskQueue(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);void func_080C90D0(void*);
u32 SceneContext_InputGetNewKeys(void*);u32 func_0800F75C(void*);void *func_0800C040(void*);u32 func_0800C05C(void*);void func_0800C130(void*);
u32 func_0800B8F0(void*,u32);u32 func_0800F7E4(void*,u32);u32 func_0800B954(void*,u32);
u32 func_0800F1E4(void*);u32 func_0800F238(void*);void func_0800F3C8(void*,u32);
void func_0800DF30(void*,u32);u32 func_0800DF34(void*);u8 *func_0800DF38(void*);
void func_0804E98C(u32,void*,u32);u32 func_080D3330(void*);void func_080D314C(void*,void*,u32);void func_080D31B0(void*,void*,u32);
void func_080CA3B0(void*,void*);void func_08050BDC(void*,u32);void func_08050BE8(void*);void func_080CA0A4(void*,u32,u32,u32);void func_080CA3FC(void*,void*);
void func_080CA304(void*);void func_0809A6F8(void*,u32);void func_080C7F74(void*);u32 func_0800FDA4(void*,u32,u32);void func_0800BA88(void*,u32,u32);
void func_080CA19C(void*);void func_080C8A2C(void*,u32);u32 func_0809E8DC(void*,u32);
#define SW(o) (*(u32*)(p+(o)))
#define SP(o) (*(u8**)(p+(o)))
static inline int dear2(u32 m,volatile ShopItem *it){int r=0;if(it->price>m)r=1;return r;}
static inline int gt(volatile ShopItem *it,u32 m){return it->price>m;}
static inline u32 price(volatile ShopItem *it){return it->price;}
static inline int dear(volatile ShopItem *it,u32 money){int r=0;if(it->price>money)r=1;return r;}
static inline volatile ShopItem *copyitem(volatile ShopItem *d,ShopItem *s){*d=*s;return d;}
typedef struct {u32 size;u32 items[40];} ShopList;
static inline void shopadd(ShopList *a,u32 n){u32 *d;if(a->size<=39){d=&a->items[a->size];if(d)*d=n;a->size++;}}
static inline void cat(u8 *dst,u8 *src){u32 len=func_080D3330(dst);u32 n;dst+=len;n=99-len;if(n){u32 m=func_080D3330(src);if(m>n)m=n;func_080D314C(dst,src,m);dst[m]=0;}}
static inline void cat2(u8 *dst,u8 *s1,u8 *s2){u32 len=func_080D3330(dst);u32 n;dst+=len;n=99-len;if(n){u32 m=func_080D3330(s1);if(m>n)m=n;func_080D314C(dst,s2,m);dst[m]=0;}}
static inline void shopB(u8 *a,u32 n){if(*(u32*)a<=39){u32*q=(u32*)(a+(*(u32*)a*4+4));if(q){u32 nn=n;*q=nn;}++*(u32*)a;}}
static inline u32 *at(ShopList *l,u32 i){return &l->items[i];}
static inline void movewords(u32 *d,u32 *first,u32 *last){if(last!=first)func_080D31B0(d,first,(u8*)last-(u8*)first);}
static inline void erase(ShopList *l,u32 *pos){if(l->size){u32 *end=&l->items[l->size];if(pos+1!=end)movewords(pos,pos+1,end);l->size--;}}
static inline int sameid2(u32 a,u32 b){int s=0;if(a==b)s=1;return s;}
static inline int sameid3(u8 *r,volatile ShopItem *it){u32 g=func_0800DF34(r);int s=0;if(g==it->id)s=1;return s;}
static inline int sameid(u8 *r,u32 id){int s=0;if(func_0800DF34(r)==id)s=1;return s;}
#define owncall(obj,arg) {void *o_=(obj);void **vt_=*(void***)((u8*)o_+8);((void(*)(void*,void*))vt_[4])(o_,arg);}
static inline int dearw(u32 money,ShopItem it){int r=0;if(it.price>money)r=1;return r;}
void func_08080CC4(u8 *p){
 volatile u16 mask; ShopOwner * volatile owner;ShopOwner *cur;u8 temp[16];ShopItem item;u8 record0[1],record1[1],record2[1],record3[1];
 u32 count2,i,j,done,extra,bags,count,qty,total,selected,expensive,otherextra;u8 *base;void *q;u32 *list,*entry,*end;
 SceneContext_SetDisplayFlagAndWait(p);func_080C7FC4(p);
 i=0;j=0;do{if((u8)func_0809E8DC(SP(8)+0x1fe4,j))shopadd((ShopList*)(p+0x2a4),i);i++;done=0;j=i;}while(j<=9);
 if(!func_0800C05C(SP(8)+500))shopB(p+0x2a4,10);
 shopB(p+0x2a4,11);shopB(p+0x2a4,12);shopB(p+0x2a4,13);shopB(p+0x2a4,14);
 func_080809E0(p);func_08080C80((i32)p,SW(0x2a8+SW(16)*4));
 {u8 *w=SceneContext_GetDisplayRegs(p);mask=63;*(u16*)(w+80)=63;}
 {ShopOwner *tmp;void *arg;tmp=func_080005D4(16);arg=SceneContext_GetDisplayRegs(p);tmp->a=0;tmp->b=0;tmp->vt=D_080E4FC0;ScreenFade_StateConstruct(&tmp->guard,arg);owner=tmp;
 ScreenFade_StartTowardZero(&tmp->guard,0x889,1,1);}owncall(SceneContext_GetTaskQueue(p),owner);done=0;
 for(;;){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 cur=owner;if((i32)(-cur->a|cur->a)>=0){
 if(done)goto finish;
 switch(SW(0x6a4)){
 case 0:
 if(SW(20)!=SW(16))func_08080C80((i32)p,SW(0x2a8+SW(16)*4));
 if(p[0x6a1]){
 selected=SW(0x2a8+SW(16)*4);item=*(D_080FE184+selected);
 expensive=dearw(*(u32*)(SP(8)+0x1aa8),item);if(expensive){func_080CA3B0(p,D_080FE228);func_08050BDC(p+0x348,144);SW(0x6a4)=3;}
 else switch(selected){
 case 10:SW(0x6a4)=1;break;
 case 11:case 12:case 13:case 14:{
 extra=0;bags=0;count=func_0800F75C(SP(8)+0x1c38);
 if(func_0800C040(SP(8)+500))bags=func_0800B8F0(func_0800C040(SP(8)+500),item.id);
 if((u8)func_0800F170(SP(8)+0x1c2c))extra=1;
 total=count+extra+bags;
 if(total==0){func_080CA3B0(p,D_080FE240);func_08050BDC(p+0x348,144);SW(0x6a4)=3;}
 else{
 count2=func_0800F7E4(SP(8)+0x1c38,item.id);extra=0;bags=0;
 if(func_0800C040(SP(8)+500))bags=func_0800B954(func_0800C040(SP(8)+500),item.id);
 if(!(u8)func_0800F170(SP(8)+0x1c2c)&&func_0800F1E4(SP(8)+0x1c2c)==1){
 *record0=func_0800F238(SP(8)+0x1c2c);{u32 got=func_0800DF34(record0);int same=((u32)(got<<6)&32);got+=same;same=0;if(got==item.id)same=1;if(same)extra=1;}
 }
 func_0804E98C(count2+extra+bags,temp,7);{u8 *r1=record1;u32 id=item.id;func_0800DF30(r1,id);}{u8 *buf;u8 *name;u32 zz;u8 *a;a=p+0x6ac;zz=0;*a=zz;name=func_0800DF38(record1);buf=a;
 cat2(buf,(u8*)((u32)name+((u32)(u16)(u32)name>>16)),name);cat(buf,D_080FE278);cat(buf,D_08118A10);cat(buf,temp);cat(buf,D_081189FC);}
 func_080CA3FC(p,p+0x6ac);func_080CA0A4(p+0x684,item.price,total,5);SW(0x6a4)=4;
 }
 }break;
 default:
 {u32 x,b;x=0;b=0;expensive=func_0800F75C(SP(8)+0x1c38);
 if(func_0800C040(SP(8)+500))b=func_0800B8F0(func_0800C040(SP(8)+500),item.id);
 if((u8)func_0800F170(SP(8)+0x1c2c))x=1;
 if(expensive+x+b==0){func_080CA3B0(p,D_080FE240);func_08050BDC(p+0x348,144);SW(0x6a4)=3;}else SW(0x6a4)=1;}
 }
 }else if((short)SceneContext_InputGetNewKeys(p)&2){if(p[0x6a8])func_080CA3B0(p,D_080FE280);else func_080CA3B0(p,D_080FE280);func_08050BDC(p+0x348,141);SW(0x6a4)=5;}
 SW(20)=SW(16);func_080C8A2C(p,SW(0x2a4));break;
 case 1:
 {ShopList *l=(ShopList*)(p+0x2a4);copyitem(&item,&D_080FE184[*at(l,SW(16))]);
 func_0809A6F8(SP(8)+0x1aa8,item.price);func_080C7F74(p);
 if(item.id==10){
 func_0800C130(SP(8)+500);func_080CA3B0(p,D_080FE2C0);
 erase(l,at(l,SW(16)));
 func_080809E0(p);SW(16)=0;SW(20)=-1;
 }else if((u8)func_0800F170(SP(8)+0x1c2c)){
 {u8 *r=SP(8)+0x1c2c;func_0800DF30(record2,item.id);func_0800F3C8(r,*record2);}func_080CA3B0(p,D_080FE310);
 }else if(func_0800F75C(SP(8)+0x1c38)){
 if(!func_0800FDA4(SP(8)+0x1c38,item.id,1))func_080CA3B0(p,D_080FE310);
 }else if(func_0800C040(SP(8)+500)){
 func_0800BA88(func_0800C040(SP(8)+500),item.id,1);func_080CA3B0(p,D_080FE328);
 }
 func_08050BDC(p+0x348,142);SW(0x6a4)=2;}break;
 case 2:if(SW(0x350)==3){func_080CA3B0(p,D_080FE37C);SW(0x6a4)=3;}break;
 case 3:if(SW(0x350)==3){func_08050BE8(p+0x348);SW(0x6a4)=0;SW(20)=-1;}break;
 case 4:
 if(SceneContext_InputGetNewKeys(p)&1){
 {u8 *sel=p+0x684;qty=*(u32*)(sel+0x14);func_080CA304(sel);}copyitem(&item,&D_080FE184[SW(0x2a8+SW(16)*4)]);func_0809A6F8(SP(8)+0x1aa8,item.price*qty);func_080C7F74(p);
 if((u8)func_0800F170(SP(8)+0x1c2c)){{u8 *r;qty--;r=SP(8)+0x1c2c;func_0800DF30(record3,item.id);func_0800F3C8(r,*record3);}}
 if(qty&&(qty=func_0800FDA4(SP(8)+0x1c38,item.id,qty))!=0){func_0800BA88(func_0800C040(SP(8)+500),item.id,qty);func_080CA3B0(p,D_080FE328);}
 else func_080CA3B0(p,D_080FE310);
 func_08050BDC(p+0x348,142);SW(0x6a4)=2;p[0x6a8]=1;
 }else if((short)SceneContext_InputGetNewKeys(p)&2){func_080CA304(p+0x684);SW(0x6a4)=0;SW(20)=-1;}
 else{u8 *sel=p+0x684;if(sel[8])func_080CA19C(sel);}break;
 case 5:if(SW(0x350)==3){ShopOwner *o=owner;if((i32)(-o->a|o->a)>=0){done=1;{u32 k=0x889;ScreenFade_StartTowardFull(&o->guard,k,1,1);}owncall(SceneContext_GetTaskQueue(p),owner);}}break;
 }
 }
 func_080C90D0(p);
 }
 finish:
 ((void(*)(void*,u32))(*(void***)((u8*)cur+8))[3])(cur,3);
}
