#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i16 x,y;} P24;
typedef struct {i16 x,y,r,b;} R24;
typedef struct {u32 n; P24 p[4];} V24;
typedef struct {u32 *data;u8 *index;u16 w,h;} G24;
typedef struct {void *root;u16 id;u8 pad[10];void *anim;void **vt;u32 vx,vy;u8 dir,pad21;u16 old,tick,reload;u8 pad28[12];u8 *base;u8 pad38[4];u8 state;} O24;
typedef struct {i32 value;u8 flag;} A24;
void sub_0802F100(void*,i32,u8); void func_0802CB60(void*);u16 func_0802CEEC(void*);void func_08031F44(void*,u16);
void func_080D30C8(void*,void*);void func_080D30CC(void*,i32,void*);void func_080D30D0(void*,void*,i32,void*);
i32 func_0800DC14(void*);u32 func_0800DBF0(u8*);u32 func_0800DB10(u8*);i32 sub_0800EE40(i32);
static inline G24 *const AsG(void *p){return (G24*)p;}
static inline R24 *copy24(R24 *d,R24 *s){if(d)*d=*s;return d;}
static inline P24 *point24(P24 *p,i32 x,i32 y){p->x=x;p->y=y;return p;}
static inline void append24(V24 *v,P24 *p){P24 *d;if(v->n<4){d=(P24*)((u32)v+4+v->n*4);if(d)*d=*p;v->n++;}}
void func_08024A64(O24 *o,A24 *a){
struct {V24 v; G24 g; R24 r0,r; P24 p[8]; u32 pair[2];u8 item1,item2;} local;G24 *grid,*g0;R24 *rect;void *root;P24 *it,*begin;u32 i;u32 current;u32 *cell;u32 height;u32 *data;u32 width;u8 *stack;
sub_0802F100(o,a->value,a->flag);func_0802CB60(o);
current=func_0802CEEC(o);if(o->old!=current)func_08031F44(o,current);
if(o->tick)o->tick--;else o->tick=o->reload;
if(o->anim)func_080D30C8(o->anim,((void**)((void**)o->anim)[1])[3]);
if((o->vx||o->vy)&&o->state!=0x35){
{void **vt=o->vt;R24 *out=&local.r0;func_080D30CC(out,(i32)o,vt[3]);}rect=copy24((R24*)(u32)&local.r,&local.r0);local.v.n=0;
switch(o->dir){
case 0:{append24(&local.v,point24(&local.p[0],rect->x,rect->b-1));append24(&local.v,point24(&local.p[1],rect->r-1,rect->b-1));break;}
case 1:{append24(&local.v,point24(&local.p[2],rect->x,rect->y));append24(&local.v,point24(&local.p[3],rect->r-1,rect->y));break;}
case 2:{append24(&local.v,point24(&local.p[4],rect->x,rect->y));append24(&local.v,point24(&local.p[5],rect->x,rect->b-1));break;}
case 3:{append24(&local.v,point24(&local.p[6],rect->r-1,rect->y));append24(&local.v,point24(&local.p[7],rect->r-1,rect->b-1));break;}
}
{u32 id=o->id;do{root=o->root;}while(0);g0=&local.g;*AsG(g0)=((G24(*)(void*,i32))(*(void***)root)[13])(root,id);}
grid=g0;i=0;if(i<local.v.n){data=grid->data;width=grid->w;it=local.v.p;}while(i<local.v.n){i32 x,y;u32 index;x=it->x>>3;y=it->y>>3;
if(data&&(u32)x<=width&&(u32)y<=grid->h){u8 *ix=grid->index;index=y*width+x;if(ix)index=ix[index];do{do{do{do{do{cell=data+index;}while(0);}while(0);}while(0);}while(0);}while(0);}else cell=0;
if(cell&&(*cell&0x1fffc)){{void **vt=*(void***)root;void **slot=vt+80;u32 value=(*cell<<15)>>17,zero;u32 *out=local.pair;zero=0;out[0]=value;out[1]=zero;((void(*)(void*,void*,i32))*slot)(root,out,0);}break;}
it++;i++;}
{P24 *end=local.v.p+local.v.n;P24 *q=local.v.p;while(q!=end)q++;}
}
if(a->flag){stack=o->base+0x1c34;
if(!(u8)func_0800DC14(stack)){local.item1=func_0800DBF0(stack);if(func_0800DB10(&local.item1)==0x4e)((void(*)(void*,i32,i32))o->vt[25])(o,1,0);}
if(!(u8)func_0800DC14(stack)){local.item2=func_0800DBF0(stack);if(func_0800DB10(&local.item2)==0x4f&&(u8)sub_0800EE40((i32)(o->base+0x1bd8)))((void(*)(void*,i32,i32))o->vt[25])(o,0,-1);}
}
}
