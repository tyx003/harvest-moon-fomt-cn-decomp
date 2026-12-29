/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 w; u16 h; } Piece;
typedef struct { u32 y:8, mode:2, effect:2, mosaic:1, color:1, shape:2, x:9, affine:3, flipx:1, flipy:1, size:2; u32 tile:10, priority:2, pal:4, unused:16; } Oam;
typedef struct { i16 x,y; u16 pal; i16 tile; u16 mode; u32 a; u8 b,c; u32 d; u8 e; } Draw;
typedef struct {Draw d; Piece parts[4];} DrawAll;
typedef struct { u32 w[8]; } Frame;
i32 func_0805E634(void*);
void func_0805E5A4(void*,i32);
void func_080D336C(void*,void*,u16,void*);
void *func_080D314C(void*,const void*,u32);
void func_0805E6E0(u8*,void*,i32,void*);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32,u32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
i32 SceneContext_GetResourceQueue(i32*);
#define H(o) (*(i16*)(p+(o)))
#define W(o) (*(i32*)(p+(o)))
#define PAL(o) palget(p+(o))
#define TILE(o) tileget(p+(o))
static inline i32 palget(u8 *a){return TilePaletteManager_PalettePool_HandleToIndex((i32)a,*(u32*)(a+4));}
static inline i32 tileget(u8 *a){return TilePaletteManager_TilePool_ResolveHandle(a,*(i32*)(a+4));}
static inline void initpiece(Piece *p) { p->w=0; p->h=0; }
static inline Frame *const FP(Frame *f){return f;}
static inline void getframe(Frame *f,u8 *a,u8 *root,i32 off) {void *v;void **vt;u32 idx;u8 *data;v=*(void**)a;vt=*(void***)v;idx=*(u16*)(a+12);{u8 **slot;slot=(u8**)(root+off);idx*=4;data=*slot;}*FP(f)=((Frame (*)(void*,u16))vt[4])(v,*(u16*)(data+idx));func_080D314C(f,f,32);}
static inline void *pieceptr(Piece *p){return (void*)p->w;}
static inline u16 piecesize(Piece *p){u32 a=p->w;u16 b=0;if(a)b=p->h;return b;}
static inline void draw(u8*p,Draw*d){u8 *o=(u8*)SceneContext_GetResourceQueue((i32*)p);func_0805E6E0(o,pieceptr((Piece*)(d+1)),piecesize((Piece*)(d+1)),d);}
static inline void GetF(Frame *t,u8 *a,u8 *root,i32 off){void *v;void **vt;u32 idx;u8 *data;v=*(void**)a;vt=*(void***)v;idx=*(u16*)(a+12);{u8 **slot;slot=(u8**)(root+off);idx*=4;data=*slot;}{u16 ix=*(u16*)(data+idx);u32 k=(ix>>16)+60;*FP((Frame*)((u8*)t+k))=((Frame (*)(void*,u16))vt[4])(v,ix);}}
void func_0805A4B8(u8*p) {
DrawAll all;
Frame f; Oam o; i32 i; u8*q; u32 n;
all.d.x=0;all.d.y=0;all.d.pal=0;all.d.tile=0;all.d.mode=0;all.d.a=0;all.d.b=0;all.d.c=0;all.d.d=0;all.d.e=0;
initpiece(&all.parts[0]);initpiece(&all.parts[1]);initpiece(&all.parts[2]);initpiece(&all.parts[3]);
if(H(0x10ea)>=0) {
func_0805E634(p+0x550);getframe(&f,p+0x550,p,0x554);*(Frame*)all.parts=f;all.d=*(Draw*)(p+0x564);
all.d.x=H(0x10ea)<=3?12:28;all.d.y=H(0x10ea)<=3?H(0x10ea)*16+56:128;
all.d.tile=TILE(0x640);all.d.pal=PAL(0x648);all.d.mode=2;all.d.e=1;draw(p,&all.d);
}
for(i=0;i<=3;i++){func_0805E5A4(p+0x358,i);{GetF((Frame*)&all,p+0x358,p,0x35c);func_080D314C(&f,&f,32);}*(Frame*)all.parts=f;
all.d.x=16;all.d.y=i*16+48;all.d.pal=PAL(0x608);all.d.tile=TILE(0x600)+i*4;all.d.mode=2;all.d.e=1;draw(p,&all.d);}
o.mode=0;o.effect=0;o.mosaic=1;o.color=0;o.shape=0;o.affine=0;o.flipx=0;o.flipy=0;o.size=1;
o.pal=(u16)PAL(0x618);o.unused=0;
H(0x8b8+HZ((u32)(p+0x8b8)))--;
while(H(0x8b8+HZ((u32)(p+0x8b8)))>=0) {
{u32 off=H(0x8b8)*8;u8 *b=p+0x73e;o.priority=*(u16*)(b+off);}
{u32 off=H(0x8b8)*8;u8 *b=p+0x738;o.x=*(i16*)(b+off);}{u32 off=H(0x8b8)*8;u8 *b=p+0x73a;o.y=*(u8*)(b+off);}
{i32 k=0x73c;o.tile=(u16)(TILE(0x610)+*(i16*)((p+k)+(H(0x8b8)<<3))*4);}
{i32 k=0x73c;if(*(i16*)((p+k)+(H(0x8b8)<<3))!=20){o.pal=(u16)PAL(0x618);}
else {o.pal=(u16)PAL(0x620);}}
q=(u8*)SceneContext_GetResourceQueue((i32*)p);n=*q;if(n<=127){{Piece *dest=(Piece*)(q+4)+n;dest->w=*(u32*)&o;dest->h=*((u16*)&o+2);}*q=n+1;}
H(0x8b8+HZ((u32)(p+0x8b8)))--;
}
}
