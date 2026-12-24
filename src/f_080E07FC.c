/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_08000608(void*);
extern void TilePaletteManager_Unresolved_080079F0(void*,i32);
extern void TilePaletteManager_TilePool_ReleaseHandle(void*,i32);
extern u8 D_080E6D38[];
void func_080E07FC(u8 *p,i32 flags){
u8 *first;u8 **end;u8 *base;u8 *cur;u8 *entry;u8 *tmp;
first=p+8;
if(first){
end=(u8**)(p+20);
if(first!=(u8*)end){
do{
--end;
tmp=*end;
if(tmp){
base=tmp;
cur=base+112;
if(base!=cur){
do{
cur-=16;entry=cur+4;
TilePaletteManager_TilePool_ReleaseHandle(entry,*(i32*)(entry+4));
TilePaletteManager_Unresolved_080079F0(entry,2);
func_08000608(*(void**)cur);
}while(base!=cur);
}
func_08000608(base);
}
}while(p+8!=(u8*)end);
}
}
*(void**)p=D_080E6D38;
if(flags&1)func_08000608(p);
}
