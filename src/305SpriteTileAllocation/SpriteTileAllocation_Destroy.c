/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E8314[], D_080E7708[];
void *func_080A38A8(i32 *p,i32 *src,i32 a,i32 b,i32 c);
typedef struct {u16 time;u8 value,pad;} TimeEntry;
extern TimeEntry *D_08105760[][4];
u8 func_080A4088(u8 a,u8 b,i32 c,i32 d);
void func_080D30CC(void*,i32,void*);
void TilePaletteManager_TilePool_ReleaseHandle(void*,i32);
void TilePaletteManager_Unresolved_080079F0(void*,i32);
void func_08000608(void*);
void func_080A41EC(u8 *p,i32 flags) {
u32 i;u8 *q;void *obj;void *member;
*(u32*)(p+36)=0x080E7708;
i=0;if(i<*(u32*)(p+16)){q=p+20;do{
obj=*(void**)p;
((void(*)(void*,i32))(*(void***)obj)[19])(obj,*q);
q++;i++;
}while(i<*(u32*)(p+16));}
member=p+4;TilePaletteManager_TilePool_ReleaseHandle(member,*(i32*)((u8*)member+4));TilePaletteManager_Unresolved_080079F0(member,2);
if(flags&1)func_08000608(p);
}
void func_080A437C(u8 *p,u8 *src,u8 mode);
