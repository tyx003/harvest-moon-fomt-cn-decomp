#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080004F4();i32 func_08000528(i32);i32 func_08000608(void*);i32 func_080D07C4(i32,i32);
extern u32 D_080E4F7C[],D_080E4F94[];extern i32 D_03000410;
void func_080D70FC(void *p,i32 flags){
*(i32*)((u8*)p+20)=(i32)D_080E4F7C;
func_08000528(1);func_080D07C4(0,*(i32*)((u8*)p+16));
*(i32*)((u8*)p+12)=(i32)D_080E4F94;D_03000410=*(i32*)((u8*)p+8);
if(*(u16*)((u8*)p+4))func_080004F4();
if((flags&=1)!=0)func_08000608((void*)((u32)p+flags-flags));
}
