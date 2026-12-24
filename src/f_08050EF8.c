/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#define TilePaletteManager_TileHandleSet_Acquire func_080083D8
#include "prelude.h"
#undef EC
void func_0804E5C8(u32 size, void *dest, u32 color);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_080005D4(u32);
extern void func_08000608(void *);
extern void TilePaletteManager_TilePool_Construct(void *);
extern void TilePaletteManager_Unresolved_080079F0(void *,i32);
extern void TilePaletteManager_TilePool_ReleaseHandle(void *,i32);
extern i32 TilePaletteManager_Unresolved_08007CE0(void *,i32);
extern void TilePaletteManager_TileHandleSet_Acquire(void *,i32,i32);
extern u32 D_080E6CF0[];
typedef struct {i32 *buf; i32 str[2];u8 flag;u8 pad[3];} E;
typedef struct {i32 a,b;} S;
typedef struct {i16 x,y;} P;
typedef struct {u32 vt;i32 a;E *arr[3];u16 h14,h16;u8 b18,b19,b1A,b1B;} O;
static inline E **slots(O *p){return p->arr;}
static inline void setpos(P *p,i32 x,i32 y){p->x=x;p->y=y;}
static inline i32 nonzero(i32 v){return (u32)(-v|v)>>31;}
void *func_08050EF8(O *self,i32 arg1,i32 arg2){
struct {S tmp; P pos;} frame; i32 *w; i32 k,i;
self->vt=(u32)D_080E6CF0;self->a=arg1;
w=(i32*)self->arr;k=2;do{*w++=0;k--;}while(k!=-1);
self->h14=0;self->h16=0;self->b18=0;self->b19=0;self->b1A=0;self->b1B=0;
i=0;do{E *arr,*e,**slot,*old;i32 j,n;E **slot2;
arr=func_080005D4(0x70);e=arr;n=6;
do{e->buf=func_080005D4(0x104);{i32 *st=e->str;TilePaletteManager_TilePool_Construct(st);st[1]=0;}e->flag=0;e++;n--;}while(n!=-1);
slot=(E**)((u32)(i*4)+(u32)self);slot=(E**)((u8*)slot+8);old=*slot;
if(arr!=old&&old){E *q=old+7;if(old!=q){do{q--;{i32 *st=q->str;TilePaletteManager_TilePool_ReleaseHandle(st,st[1]);TilePaletteManager_Unresolved_080079F0(st,2);}func_08000608(q->buf);}while(old!=q);}func_08000608(old);}
*slot=arr;j=0;slot2=(E**)((u32)(i*4)+(u32)self);slot2=(E**)((u8*)slot2+8);
do{E *base=*slot2;E *c=base+j;i32 *s;i32 r;
TilePaletteManager_TileHandleSet_Acquire(&frame.tmp,arg2,3);s=c->str;
if((i32*)&frame.tmp!=s){TilePaletteManager_TilePool_ReleaseHandle(s,s[1]);s[1]=TilePaletteManager_Unresolved_08007CE0(s,frame.tmp.b);}
TilePaletteManager_TilePool_ReleaseHandle(&frame.tmp,frame.tmp.b);TilePaletteManager_Unresolved_080079F0(&frame.tmp,2);
r=nonzero(s[1]);
if(r!=0){i32 *buf=c->buf;P *pos=&frame.pos;setpos(pos,4,2);func_0804E5C8(*(u32*)pos,buf+1,0);r=1;}c->flag=r;j++;
}while(j<=6);i++;
}while(i<=2);self->b1A=1;return self;
}
