#include "prelude.h"

#define AmbientActorSpawn_PopulateSeasonalGroup func_0803A128

void *__builtin_new(u32);void func_08039C2C(void*,void*,i32,i32);i32 sub_0803A158(void*,void*,i32);i32 func_080AB1C0(i32);
extern u8 D_080F191E[],D_080F1950[];
extern u8 D_080E75E8[];
extern u8 D_080E7600[];
extern u8 D_080E7618[];
extern u8 D_080E7630[];
extern u8 D_080E7648[];
extern u8 D_080E7660[];
extern u8 D_080E7678[];
extern u8 D_080E7690[];
extern u8 D_080E76A8[];
extern u8 D_080E76C0[];
extern u8 D_080E76D8[];
extern u8 D_080E76F0[];
typedef struct ObjA{u8 base[76];void*vt;u32 state;i16 x,y;i32 fx,fy;u16 timer;u8 flag;} ObjA;
static inline void push(u8*p,ObjA*v){if(*(u32*)p<=2){u32*q=(u32*)(p+(*(u32*)p*4+4));if(q)*q=(u32)v;++*(u32*)p;}}
static inline void position(ObjA*p,i32 x,i32 y){p->x=x;p->y=y;p->timer=0;p->flag=0;p->fx=p->x<<16;p->fy=p->y<<16;}
static inline ObjA *construct(void*b,i32 x,i32 y,i32 id,void*vt,i32 size){ObjA*p;p=__builtin_new(size);func_08039C2C(p,b,id,1);p->vt=vt;p->state=0;position(p,x,y);return p;}
static inline void Init(void*p,void*b,i32 id,i32 f){func_08039C2C(p,b,id,f);}
static inline i32 Upd(void*q,void*st,i32 m){return sub_0803A158(q,st,m);}
void AmbientActorSpawn_PopulateSeasonalGroup(u8*d,void*b,i32 kind,u8 mode){u8 (*table)[5];i32 count,index,amount,col,i,x,y; i16 roll;ObjA*p,*q;void *vt;do{do{do{do{do{table=(u8(*)[5])D_080F1950;}while(0);}while(0);}while(0);}while(0);}while(0);if(!mode)table=(u8(*)[5])D_080F191E;count=4;if(!mode)count=10;roll=func_080AB1C0(99);index=0;amount=0;col=0;switch(kind){case 0:col=0;break;case 1:col=1;break;case 2:col=2;break;case 3:col=3;break;}for(i=0;i<count;i++){if(roll<table[i][col]){index=i;amount=table[i][4];break;}roll-=table[i][col];}if(index&&mode)index+=9;if(amount>1)amount=func_080AB1C0(amount-1)+1;while(amount>0){x=func_080AB1C0(392)+184;if(x<=239)y=func_080AB1C0(56)+496;else y=func_080AB1C0(48)+552;switch(index){case 1:p=__builtin_new(100);Init(p,b,2486,1);vt=D_080E76F0;init:p->vt=vt;p->state=0;position(p,x,y);add:do{do{do{do{push(d+8,p);}while(0);}while(0);}while(0);}while(0);break; case 2:p=__builtin_new(100);func_08039C2C(p,b,16,1);vt=D_080E76D8;goto init; case 3:p=__builtin_new(100);Init(p,b,987,1);vt=D_080E76C0;goto init; case 4:p=__builtin_new(100);Init(p,b,2054,1);vt=D_080E76A8;goto init; case 5:p=__builtin_new(108);Init(p,b,514,1);p->vt=D_080E7690;p->state=0;position(p,x,y);*(u32*)((u8*)p+104)=0;goto add; case 6:q=__builtin_new(136);Init(q,b,676,1);q->vt=D_080E7678;q->state=0;((u8*)q)[120]=Upd(q,&q->state,-1);((u8*)q)[121]=255;q->timer=0;q->flag=0;q->fx=q->x<<16;q->fy=q->y<<16;((u8*)q)[132]=248;do{do{do{do{push(d+8,q);}while(0);}while(0);}while(0);}while(0);break;case 7:p=__builtin_new(100);Init(p,b,2171,1);vt=D_080E7660;goto init; case 8:p=__builtin_new(100);Init(p,b,1628,1);vt=D_080E7648;goto init; case 9:p=__builtin_new(100);Init(p,b,2297,1);vt=D_080E7630;goto init; case 10:p=__builtin_new(100);Init(p,b,2473,1);vt=D_080E7618;goto init; case 11:p=__builtin_new(100);Init(p,b,2301,1);vt=D_080E7600;goto init; case 12:q=__builtin_new(100);func_08039C2C(q,b,21,0);q->vt=D_080E75E8;q->state=0;Upd(q,&q->state,-1);q->timer=0;q->flag=0;q->fx=q->x<<16;q->fy=q->y<<16;do{do{do{do{push(d+8,q);}while(0);}while(0);}while(0);}while(0);break;}amount--;}}
