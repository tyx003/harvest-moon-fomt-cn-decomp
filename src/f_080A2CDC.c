/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HIGH_HALF(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u16 x,y,pal,tile,one;u32 a;u8 b,c;u32 d;u8 e;} DrawParams32;
typedef struct {u32 ptr;u16 n,pad;} AnimPart32;
typedef struct {AnimPart32 part[4];} AnimBlock32;
typedef struct {i8 id;u8 a;u8 kind:4,x:4;u8 y:4,z:4;} __attribute__((packed)) GridItem32;
void func_0805E634(void*);void func_0805E5A4(void*,u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 SceneContext_GetResourceQueue(void*);void func_0805E6E0(i32,u32,u16,DrawParams32*);
void func_080D314C(void*,void*,i32);
void func_080A2FC0(void*,i32,i32,i16,i32,i32);
void func_080A3050(void*,i32,i32,i32,i32);
void func_081FBB00(void*,i32,i32,i16,i32,i32);
static inline void InitDraw32(DrawParams32 *p,u8 *q){u8 b;u16 z;b=HIGH_HALF(q);z=0;p->x=z;p->y=z;p->pal=z;p->tile=z;p->one=z;p->a=z;p->b=b;p->c=b;p->d=z;p->e=b;}
static inline void InitPart32(AnimPart32*p){p->ptr=0;p->n=0;}
typedef struct {u8 bytes[3];u8 last;} __attribute__((aligned(4))) TargetFn;
extern i32 func_080D30D0(void *, void *, u16, TargetFn);
static inline void callF(AnimBlock32 *out, void *m, u16 k, TargetFn *fn){func_080D30D0(out,m,k,*fn);}
static inline void GetBlock32(AnimBlock32*out,u8 *a,u8 *base,u32 off){void *res=*(void**)a;u8 *vt=*(u8**)res;u32 i=*(u16*)(a+0xc);u8 **tp=(u8**)(base+off);u32 o=i*4;u8 *t=*tp;callF(out,res,*(u16*)(t+o),(TargetFn*)(vt+16));}
static inline u32 rd(u32*p){return *p;}

static inline u16 at16(u16*t,u32 k){return t[k];}
static inline void DrawPart32(i32 r,u32 q,AnimPart32*pt,DrawParams32*d){u16 n; u32 q2=q; n=0; if(q2)n=pt->n; func_0805E6E0(r,q,n,d);}

/* Draws one object: its main animated part, then each occupied slot of the 9-entry item grid
 * (id != -1) with that item's own animation, then the value bar and the numbered tile rows. */
void func_080A2CDC(u8*obj){
DrawParams32 draw,*dp;AnimBlock32 block,tmp;u8 *anim;u8 *anim_base;GridItem32 *item;i32 item_count,i,j,x,style;u16 bar_value;
InitDraw32(&draw,obj);
InitPart32(&block.part[0]);InitPart32(&block.part[1]);InitPart32(&block.part[2]);InitPart32(&block.part[3]);
anim_base=obj+0x110;func_0805E634(anim_base);GetBlock32(&tmp,anim_base,obj,0x114);func_080D314C(&tmp,&tmp,32);block=tmp;
draw=*(DrawParams32*)(obj+0x124);
draw.x=obj[0x1E4]*34+16;draw.y=obj[0x1E5]*20+48;
{u8*src=obj+0x1A4;draw.tile=TilePaletteManager_TilePool_ResolveHandle(src,*(i32*)(src+4));}
{u8*src=obj+0x1AC;draw.pal=TilePaletteManager_PalettePool_HandleToIndex(src,*(i32*)(src+4));}
draw.one=1;draw.e=1;
{i32 sheet=SceneContext_GetResourceQueue(obj);u32 part_ptr=rd(&block.part[0].ptr);u16 part_n=0;if(part_ptr)part_n=block.part[0].n;func_0805E6E0(sheet,part_ptr,part_n,&draw);}
anim=obj+0xE0;dp=&draw;item=(GridItem32*)(obj+0x1EC);item_count=9;
do{
if(item->id!=-1){
func_0805E5A4(anim,item->kind);GetBlock32(&tmp,anim,obj,0xE4);func_080D314C(&tmp,&tmp,32);block=tmp;
draw=*(DrawParams32*)(obj+0xF4);
dp->x=item->x*34+10;dp->y=item->y*20+42;
{u8*src=obj+0x194;u32 off=HIGH_HALF(item_count)+0x16C;dp->tile=({u32 kk=item->kind*2;*(u16*)(obj+off+kk);})+TilePaletteManager_TilePool_ResolveHandle(src,*(i32*)(src+4));}
{u8*src=obj+0x19C;dp->pal=TilePaletteManager_PalettePool_HandleToIndex(src,*(i32*)(src+4));}
dp->one=1;dp->e=1;{i32 sheet=SceneContext_GetResourceQueue(obj);u32 part_ptr=rd(&block.part[0].ptr);u16 part_n=0;if(part_ptr)part_n=block.part[0].n;func_0805E6E0(sheet,part_ptr,part_n,&draw);}
}item++;item_count--;
}while(item_count>=0);
bar_value=*(u16*)(obj+0x1E0)+1;if((i16)bar_value>200)bar_value=200;
/* @pin +0x22E: C046C046  汉化组二进制改造：把 bl func_080A3050 改成 nop nop（参数设置保留） */
func_081FBB00(obj,17,1,(i16)bar_value,3,i=0);func_080A3050(obj,65,2,10,i);func_080A3050(obj,128,2,*(i16*)(obj+0x1E2)+11,i);x=10;do{
{i32 st=0;if(i==0)st=1;else if(i==6)st=2;func_080A3050(obj,x,21,i+15,st);}x+=34;i++;
}while(i<=6);
j=0;do{u8*q;i32 x2,y,off,k,jn;k=0;{i32 t=j*8;jn=j+1;off=t-j;}x2=2;y=j*20;{u32 o2=off+0x1B4;q=(u8*)(o2+(u32)obj);}do{if(*q){style=0;if(k==0)style=1;else if(k==6)style=2;func_080A2FC0(obj,x2,y+42,*q,2,style);}q++;x2+=34;k++;}while(k<=6);j=jn;}while(j<=5);}
