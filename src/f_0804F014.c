/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_PaletteHandleSet_Acquire func_08007778
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#define TilePaletteManager_TileHandleSet_Acquire func_080083D8
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E4FF4[],D_080E5018[],D_080E6CC8[],func_080E6CF0[],D_080E6CB8[],D_080E6D10[],D_080E6CA8[],D_084AE370[],D_084AF4E4[],D_084AE488[];
extern u32 D_080F97D0,D_080F97CC;
void *func_080005D4(u32);
void func_08000608(void*);
void TilePaletteManager_PaletteHandleSet_Acquire(void*,i32);
void TilePaletteManager_TileHandleSet_Acquire(void*,i32,i32);
void TilePaletteManager_TilePool_Construct(void*);
void TilePaletteManager_Unresolved_080079F0(void*,i32);
void TilePaletteManager_TilePool_ReleaseHandle(void*,i32);
i32 TilePaletteManager_Unresolved_08007CE0(void*,i32);
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
void func_080AD77C(void*);
void func_080AD638(void*);
void func_0805E410(void*,void*);
void func_0805E568(void*,void*,i32,i32);
#define W(p,o) (*(u32*)((u8*)(p)+(o)))
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
#define B(p,o) (*((u8*)(p)+(o)))
typedef struct {u32 a,b;} Owner;
typedef struct {u32 a:2,b:5,c:2,d:10,e:4,f:9;} Bits;
typedef struct {u32 a:5,b:10,c:4,d:4,e:9;} TileBits;
typedef struct {u8 a:2,b:5; u16 c:2; u32 d:10; u8 e:4; u32 f:9;} RBits;
typedef struct {u8 a:1,b:1;} Fl2;
typedef struct {u16 count:14,flag:1,mode:1;} DestFlags;
typedef struct {void *tiles; Owner owner; u8 flag; u8 pad[3];} Row;
typedef struct {void *vt,*base; Row *rows[3];u16 a,b;u8 c,d,e,f;} Grid;
static inline void initnode(void *p,void *vt,void *data) {
W(p,0)=0;W(p,4)=0;W(p,8)=(u32)vt;W(p,12)=(u32)data;
}
typedef struct {u16 w,h; struct{u8 q[3];} e_[0];} Size4f;

typedef struct {i16 x,y;} P4;
static inline void setpos(P4 *p,i32 x,i32 y){p->x=x;p->y=y;}
static inline void clear4f(Row *row){u8 *t=row->tiles; P4 s; setpos(&s,4,2); func_0804E5C8(*(u32*)&s,t+4,0);}
#ifndef HZ
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#endif
void *func_0804F014(u8 *p,i32 a,u32 b,i32 c,i32 d,i32 e,i32 f) {

i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdi11; i32 pdi12; i32 pdi13; i32 pdi14; i32 pdi15; i32 pdi16; i32 i,j,n;u32 flag;
u32 z;
u32 *q;
u8 *base,*other;
Grid *grid;

((Bits*)p)->a=a;
((Bits*)p)->b=b;
((Bits*)p)->c=b>>3;
((Bits*)p)->d=((b&7)<<6)+20;
((Bits*)p)->e=c;
W(p,4)=d;W(p,8)=0;B(p,12)=0;B(p,13)=1;
TilePaletteManager_PaletteHandleSet_Acquire(p+16,f);
TilePaletteManager_TileHandleSet_Acquire(p+24,e,2);
{u8 *q=p+32; u8 *dd;
W(q,0)=0;W(q,4)=0;W(q,8)=(u32)D_080E4FF4; dd=p+48; W(q,12)=(u32)dd;
W(dd,0)=0;W(dd,4)=0;W(dd,8)=(u32)D_080E5018;
W(q,16)=(u32)(p+44); W(q,20)=(u32)dd;
{u8 *ee=p+60; W(ee,0)=0; {u8 *q2=p+192; W(q2,0)=0;W(q2,4)=0;W(q2,8)=(u32)D_080E6CC8;W(q2,12)=(u32)ee;}}
}
grid=(Grid*)(p+208);
grid->vt=func_080E6CF0;grid->base=p+16;
{u32 *q=(u32*)grid->rows; i32 n=2; do {*q++=0;}while(--n!=-1);}
grid->a=0;grid->b=0;grid->c=0;grid->d=0;grid->e=0;grid->f=0;
for(i=0;i<=2;i++){
Row *rows,*row; i32 n;
rows=func_080005D4(112);
row=rows;n=6;
do {
{void **cursor=(void **)row; *cursor++=func_080005D4(260); TilePaletteManager_TilePool_Construct(cursor); ((Owner *)cursor)->b=0; row->flag=0;}
row++;}while(--n!=-1);
{ Row **slot; Row *old; slot=(Row**)((u32*)grid+i); slot+=2; old=*slot;
if(rows!=old && old!=0){
Row *end=old+7;
while(old!=end){Owner *o;--end;o=&end->owner;TilePaletteManager_TilePool_ReleaseHandle(o,o->b);TilePaletteManager_Unresolved_080079F0(o,2);func_08000608(end->tiles);}
func_08000608(old);
}
*slot=rows; }
{Row **s2; for(j=0,s2=(Row**)((u32*)grid+i),s2+=2;j<=6;j++){
Row *row2; struct {u32 a,b; struct{u8 q[3];} e_[0];} tmp; Owner *o; u32 fl;
{Row *bs=*s2; row2=bs+j;}
TilePaletteManager_TileHandleSet_Acquire(&tmp,e,3);
o=&row2->owner;
if((Owner*)&tmp!=o){TilePaletteManager_TilePool_ReleaseHandle(o,o->b);o->b=TilePaletteManager_Unresolved_08007CE0(o,tmp.b);}
TilePaletteManager_TilePool_ReleaseHandle(&tmp,tmp.b);TilePaletteManager_Unresolved_080079F0(&tmp,2);
fl=(u32)(-o->b | o->b)>>31;
if(fl){clear4f(row2);fl=1;}
row2->flag=fl;
}}
}
z=0;
grid->e=1;
func_080AD77C(p+236);
{u8 *q=p+288; W(q,0)=z;W(q,4)=z;W(q,8)=(u32)D_080E6CB8;W(q,12)=(u32)(p+208);}
{u32 bank,tile,fl,count; u8 *other;
bank=((u32)H(p,0)<<23)>>30;tile=((RBits*)p)->d;
count=D_080F97D0>>5;
do{fl=0;if(d==1)fl=1;}while(0);
other=p+304;
{u32 data=D_080F97CC;u32 dest=(bank<<14)+(tile<<5)+MEM_VRAM;
W(other,0)=z;W(other,4)=z;W(other,8)=(u32)D_080E6D10;W(other,12)=data;W(other,16)=dest;}
((DestFlags*)(other+20))->count=count;
((DestFlags*)(other+20))->flag=0;
((DestFlags*)(other+20))->mode=fl;
{u32 zz=HZ(other); if(zz){z=count;}}
}
{u32 bank,tile,pal,count; u8 *other;
bank=((u32)B(p,0)<<25)>>27;tile=((RBits*)p)->d;pal=((u32)B(p,2)<<25)>>28;
{u8 *h=p+16; count=TilePaletteManager_PalettePool_HandleToIndex(h,W(h,4));}
other=p+328;W(other,0)=z;W(other,4)=z;W(other,8)=(u32)D_080E6CA8;
((TileBits*)(other+12))->a=bank;
((TileBits*)(other+12))->b=tile;
((TileBits*)(other+12))->c=pal;
((TileBits*)(other+12))->d=count;
}
W(p,344)=z;
func_0805E410(p+352,D_084AE370);other=p+400;func_0805E410(other,D_084AF4E4);
func_0805E568(p+448,other,0,256);
TilePaletteManager_TileHandleSet_Acquire(p+468,e,7);
((Fl2*)(p+476))->a=0;((Fl2*)(p+476))->b=0;
func_080AD638(p+484);TilePaletteManager_PaletteHandleSet_Acquire(p+488,f);
((Fl2*)(p+496))->a=0;((Fl2*)(p+496))->b=0;
n=3;do{}while(--n!=-1);
B(p,1280)=0;other=p+1284;func_0805E410(other,D_084AE488);func_0805E568(p+1332,other,0,256);
TilePaletteManager_PaletteHandleSet_Acquire(p+1352,f);B(p,1360)|=63;
 z=100; z=101; z=102; z=103; z=104; z=105; z=106; z=107; z=108; z=109; z=110;
     z=100; z=101; z=102; z=103; z=104; z=105; z=106; z=107; z=108; z=109; z=110; z=111; z=112; z=113; z=114; z=115; z=116; z=117; z=118; z=119; z=120; z=121; z=122; z=123; z=124; z=125; z=126; z=127; z=128; z=129; z=130; z=131; z=132; z=133; z=134; z=135; z=136; z=137; z=138; z=139; z=140; z=141; z=142; z=143; z=144;
    return p;
}
