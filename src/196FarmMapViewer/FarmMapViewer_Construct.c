/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Construct func_0800844C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed,aligned(2))) {u16 map:10;i16 x:16;i16 y:16;} Loc;
typedef struct {Loc loc;u8 rest[18];} Actor;
typedef struct {u32 a;u32 b;i16 x;i16 y;} Pt12;
extern u8 D_080E6F1C[],D_080E6F10[],D_082AD1F0[],D_084D977C[];
void *func_080005D4(i32 arg0);
void *SceneContext_Construct(void * arg0);
void func_0807530C(void * arg0);
void *func_0805E410(void * arg0,void * arg1);
void *func_0805E568(void * arg0,void * arg1,i32 arg2,i32 arg3);
void func_080E1834(void * arg0);
void func_0805E4D4(void * arg0,void * arg1,u32 arg2);
void func_08075444(void * arg0,void * arg1);
u32 func_0800E904(Actor *,void * arg0);
void func_080D33E8(void * arg0,const void * arg1,i32 arg2);
void func_0806EDC4(void * arg0,u32 arg1,i32 arg2,i32 arg3,i32 arg4);
void *func_08009C44(void * arg0);
u32 func_0809AB4C(Actor *,void * arg0);
i32 func_0800E914(void * arg0);
i32 func_0800E920(void * arg0);
i32 func_0800F170(void * arg0);
i32 func_0800F1E4(void * arg0);
i8 func_0800F238(void * arg0);
i32 func_0800DF34(void * arg0);
i32 func_0800F6F4(void * arg0,i32 arg1);
void *func_0800C040(void * arg0);
i32 func_0800BA24(void * arg0,i32 arg1);
void func_0800FFC0(void *,void * arg0);
u32 func_0809DD64(Actor *,void * arg0);
u32 func_0800CE54(void *);
i32 func_0800D038(void *);
i32 func_0800CEF0(void *,u32);
void *func_0800CF18(void * arg0,u32 arg1);
u32 func_0800C550(void *);
i32 func_0800C6B8(void * arg0);
void *func_0800C5AC(void * arg0,u32 arg1);
void *func_0800C680(void * arg0,u32 arg1);
i32 func_0809B6E4(void * arg0);
i32 GameDate_GetEffectiveSeason(void * arg0);
i32 func_080A190C(void * arg0,u32 arg1,i32 arg2);
void func_080A16F4(Pt12 *,void * arg0,u32 arg1);
i32 func_08009B20(void * arg0);
void func_0806F800(void * arg0,u32 arg1);
void func_080D30CC(void * arg0,i32 arg1,void * arg2);
typedef struct {u32 a;void *vt;u8 *base;void *owner;u32 x,y;u8 rest[0x188];} Obj701;
typedef struct {void *p;u32 pad;struct{u8 q[3];} e[0];} Own701;
typedef union {struct {Loc v;u16 pad;Actor t;} s;Pt12 r;} Work701;
static inline void Draw(Obj701 *o,const Loc *l,i32 kind){func_0806EDC4(o,l->map,l->x,l->y,kind);}
#define DRAW(k) Draw(o,&v,k)
#define TA(a) ((Actor*)((u8*)&own+HZ(a)+16))
#define VA(a) ((Loc*)((u8*)&own+HZ(a)+8))
static inline void CPL(Loc *d,Loc *s){*d=*s;}
static inline void FFF4(Loc *d,void *s){func_0800FFC0(d,s);}
static inline void CP(Loc *d,Actor *s){*d=s->loc;}
#define CD(f,arg,k) {i32 kind=k;void*a_=(arg);u32 r_=f(TA(a_),a_);CP(&v,&t);DRAW(kind);}
static inline void E838(void *a,void *b,i32 i,i32 k){func_0805E568(a,b,i,k);}
static inline void F7FC(void *a,Loc *l){func_08075444(a,l);}
static inline u32 Count701(u8 *a){return *(u16*)(a+0x22);}
static inline void F17C(void *o,u32 m,i32 x,i32 y,i32 k){func_0806EDC4(o,m,x,y,k);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void *func_0806FE18(u32 *out,u8 *base,void **owned)
{
 Own701 own;
 Loc v;
 Actor t;
 Obj701 *o;
 Loc *pv;
 u8 *b;
 out[0]=(u32)D_080E6F1C;
 {void *mem=func_080005D4(0x1a0);
 {void *x=*owned;*owned=0;own.p=x;}
 o=mem;}
 SceneContext_Construct(o);
 o->vt=D_080E6F10;
 do{do{o->base=base;}while(0);}while(0);
 {void *t=own.p;own.p=0;o->owner=t;}
 o->x=0;o->y=0;
 func_0807530C((u8*)o+0x18);
 {u8 *p=(u8*)o+0x20;i32 j;
 func_0805E410(p,D_082AD1F0);
 E838((u8*)o+0x50,p,0,256);
 E838((u8*)o+0x64,p,1,256);
 E838((u8*)o+0x78,p,2,256);
 E838((u8*)o+0x8c,p,3,256);
 func_0805E410((u8*)o+0xa0,D_084D977C);
 {u32 *q=(u32*)((u8*)o+0xd0);q[0]=0;q[1]=0;q+=2;q[1]=0;}
 p+=0xc0;j=3;pv=&v;
 for(;j!=-1;p+=0x30,j--) func_080E1834(p);
 }
 {u32 i=0;u8 *pp;u32 n;u8 *qq;{u8 *t=(u8*)o+0x20;n=*(u16*)(t+0x22);pp=t;}qq=(u8*)o+0xa0;
 for(;i<n;i++){func_0805E4D4(VA(i),pp,i);F7FC((u8*)o+0x18+HZ(i),VA(i<<1));}
 i=0;n=*(u16*)(qq+0x22);
 for(;i<n;i++){func_0805E4D4(VA(i),qq,i);F7FC((u8*)o+0x18+HZ(i),VA(i<<1));}
 }
 b=o->base+0x1bd8;
 CD(func_0800E904,b,0);
 if(!(o->base[0x219c]&16)) CD(func_0809AB4C,o->base+0x1c70,1);
 {void *item=func_08009C44(o->base+0x14);
 if(item && !(o->base[0x219a]&2) && !(o->base[0x21a1]&4)) CD(func_0809AB4C,item,4);}
 if((u8)func_0800E914(b) && ((u8)func_0800F170(b+0x54)||func_0800F1E4(b+0x54)!=4)){
 i32 kind=3;FFF4(&v,o->base+0x1ca0);DRAW(kind);
 }
 {i8 id;
 if((u8)func_0800E920(b) && ((u8)func_0800F170(b+0x54)||func_0800F1E4(b+0x54)!=1||(id=func_0800F238(b+0x54),func_0800DF34(&id)!=0x35)) && func_0800F6F4(b+0x60,0x35)<0){
 void *item=func_0800C040(o->base+0x1f4);
 if(!item||func_0800BA24(item,0x35)<0){i32 kind=2;CPL(&v,(Loc*)(o->base+0x1ccc));DRAW(kind);}
 else func_0806EDC4(o,29,0,0,2);
 }}
 CD(func_0809DD64,o->base+8208,14);
 CD(func_0809DD64,o->base+8244,11);
 CD(func_0809DD64,o->base+8280,15);
 CD(func_0809DD64,o->base+8316,10);
 CD(func_0809DD64,o->base+8352,16);
 CD(func_0809DD64,o->base+8388,13);
 CD(func_0809DD64,o->base+8424,12);
 {u8 *p=o->base+0x5f0;u32 i,n=func_0800CE54(p);i32 selected=func_0800D038(p);
 for(i=0;i<n;i++){
 if(selected<0||i!=selected){
 i32 kind=7;void *item=(void*)func_0800CEF0(p,i);
 if(!item){kind=8;item=func_0800CF18(p,i);}
 if(item){u32 r_=func_0809AB4C(TA(item),item);CP(&v,&t);Draw(o,&v,kind);}
 }}}
 {u8 *p=o->base+0x410;u32 i,n=func_0800C550(p);i32 selected=func_0800C6B8(p);
 for(i=0;i<n;i++){
 void *item;
 if(selected<0||i!=selected){
 item=func_0800C5AC(p,i);
 if(item){i32 kind,c;u32 r_;c=func_0809B6E4(item);kind=6;if(c==1)kind=5;r_=func_0809AB4C(TA(item),item);CP(&v,&t);Draw(o,&v,kind);}
 }
 {void *it=func_0800C680(p,i);
 if(it){CPL(&v,(Loc*)it);Draw(o,&v,9);}}
 }}
 CD(func_0809AB4C,o->base+0x34dc,19);
 if(GameDate_GetEffectiveSeason(o->base+0x10)==2){
 u8 *p=o->base+0x34c8;u32 i;
 for(i=0x5b;i<=0x5d;i++){
 if((u8)func_080A190C(p,i,2)){
 func_080A16F4((Pt12*)VA(i),p,i);func_0806EDC4(o,((u32*)&own)[3],((Pt12*)&v)->x+8,((Pt12*)&v)->y+8,17);
 }}}
 if((u8)func_08009B20(o->base+0x14))F17C(o,2,136,360,18);
 {u32 i;for(i=0;i<=3;i++)func_0806F800(o,i);}
 if(own.p)func_080D30CC(own.p,3,*(void**)(*(u8**)own.p+8));
 out[1]=(u32)o;
 if(*owned)func_080D30CC(*owned,3,*(void**)(*(u8**)*owned+8));
 return out;
}
