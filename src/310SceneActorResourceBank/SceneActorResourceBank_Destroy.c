/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08000608(void *);
void TilePaletteManager_PalettePool_Release(void *, i32);
void TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);
void func_0803AA0C(i32, i32);
void func_080AAD1C(i32, i32);
void func_080D30CC(void *, i32, void *);
void func_080AC294(void *arg0, i32 arg1) {
 u32 count; void **slot; void *p; i32 a,b; void *begin; void *end;
 count=0; slot=arg0+4;
 do {
 p=*slot;
 if(p) func_080D30CC(p,3,*(void **)(*(u8 **)(p+0x14)+8));
 slot++; count++;
 } while(count<=99);
 p=*(void **)(arg0+0x1028);
 if(p) func_080D30CC(p,3,*(void **)(*(u8 **)(p+0x24)+8));
 a=*(i32 *)(arg0+0x1024);
 if(a) func_080AAD1C(a,3);
 b=*(i32 *)(arg0+0x1020);
 if(b) func_0803AA0C(b,3);
*(void **)(arg0+0xff0)=D_080E4E68;
*(void **)(arg0+0xfc0)=D_080E4E68;
*(void **)(arg0+0xf90)=D_080E4E68;
*(void **)(arg0+0xf60)=D_080E4E68;
*(void **)(arg0+0xf30)=D_080E4E68;
*(void **)(arg0+0xf00)=D_080E4E68;
*(void **)(arg0+0xed0)=D_080E4E68;
*(void **)(arg0+0xea0)=D_080E4E68;
*(void **)(arg0+0xe70)=D_080E4E68;
*(void **)(arg0+0xe40)=D_080E4E68;
*(void **)(arg0+0xe10)=D_080E4E68;
*(void **)(arg0+0xde0)=D_080E4E68;
*(void **)(arg0+0xdb0)=D_080E4E68;
begin=arg0+0xd10;
 if(begin) {
 end=arg0+0xdac;
 if(begin!=end) do {
 end-=12;
 TilePaletteManager_PalettePool_ReleaseHandle(end,*(i32 *)(end+4));
 TilePaletteManager_PalettePool_Release(end,2);
 } while(begin!=end);
 }
 p=*(void **)arg0;
 if(p) func_080D30CC(p,3,*(void **)(*(u8 **)(p+0x90)+8));
 if(arg1&1) func_08000608(arg0);
}
