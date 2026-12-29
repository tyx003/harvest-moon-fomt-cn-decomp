/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define IntrusiveTaskList_NodeDestroy func_080098B4
// WCFLAGS: -O1
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08000608(void *);
void TilePaletteManager_PalettePool_Release(void *,i32); void TilePaletteManager_PalettePool_ReleaseHandle(void *,i32);
void TilePaletteManager_Unresolved_080079F0(void *,i32); void TilePaletteManager_TilePool_ReleaseHandle(void *,i32);
void IntrusiveTaskList_NodeDestroy(void *,i32); void func_080D30CC(void *,i32,void *);
void func_080E03D8(u8 *arg0,i32 arg1) {
u8 *base,*begin1,*end1,*begin2,*end2,*listEnd,*p38,*p30; u32 *it; u8 *cur;
base=arg0+0x70;
begin1=arg0+0x38C;
if(begin1!=NULL){end1=arg0+0x41C;if(begin1!=end1){do{end1-=24;func_080D30CC(end1,0,*(void **)(*(u8 **)(end1+8)+12));}while(arg0+0x38C!=end1);}}
begin2=base+0x304;listEnd=arg0+0x54;p38=arg0+0x38;p30=arg0+0x30;
if(begin2!=NULL){end2=base+0x31C;if(begin2!=end2){do{end2-=8;TilePaletteManager_TilePool_ReleaseHandle(end2,*(i32 *)(end2+4));TilePaletteManager_Unresolved_080079F0(end2,2);}while(begin2!=end2);}}
if(listEnd!=NULL){it=(u32 *)(arg0+0x70);while(listEnd!=(u8 *)it){--it;cur=(u8 *)*it;if(cur){IntrusiveTaskList_NodeDestroy(cur+8,2);TilePaletteManager_TilePool_ReleaseHandle(cur,*(i32 *)(cur+4));TilePaletteManager_Unresolved_080079F0(cur,2);func_08000608(cur);}}}
cur=*(u8 **)(arg0+0x50);if(cur){IntrusiveTaskList_NodeDestroy(cur+8,2);TilePaletteManager_TilePool_ReleaseHandle(cur,*(i32 *)(cur+4));TilePaletteManager_Unresolved_080079F0(cur,2);func_08000608(cur);}
IntrusiveTaskList_NodeDestroy(p38,2);TilePaletteManager_PalettePool_ReleaseHandle(p30,*(i32 *)(p30+4));TilePaletteManager_PalettePool_Release(p30,2);
*(void **)arg0=D_080E4E68;if(arg1&1)func_08000608(arg0);
}
