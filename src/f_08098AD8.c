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

typedef struct {u32 y:8,a:2,b:2,c:1,d:1,e:2,x:9,f:3,g:1,h:1,i:2;u16 tile:10,prio:2,pal:4;u16 extra;} Spr;
u16 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);u8 *SceneContext_GetResourceQueue(void*);void func_08099E18();
static inline u16 pal(u8 *p){return TilePaletteManager_PalettePool_HandleToIndex(p,*(i32*)(p+4));}
static inline i32 tile(u8 *p){return TilePaletteManager_TilePool_ResolveHandle(p,*(i32*)(p+4));}
void func_08098AD8(u8 *obj,u8 mode){
Spr s;i32 i,j,x;
func_08099E18();
if(mode==1){
s.a=0;s.b=0;s.c=1;s.d=0;s.e=0;s.f=0;s.g=0;s.h=0;s.i=1;
s.pal=pal(obj+0x308);s.extra=0;s.prio=1;
for(i=0;i<=4;){i32 row; i32 yy; i32 next; j=0; yy=i*16; row=(((i<<2)-1)+(next=i+1))<<2; x=152;do{
u8 *p;u32 c;u8 *q;
s.x=x;s.y=yy+16;s.tile=tile(obj+0x300)+ (row+j*4);
p=SceneContext_GetResourceQueue(obj);c=*p;if(c<=127){q=p+(c*8+4);*(u32*)q=*(u32*)&s;*(u16*)(q+4)=*(u16*)((u8*)&s+4);*p=c+1;}
x+=16;j++;}while(j<=4);i=next;}
}}
