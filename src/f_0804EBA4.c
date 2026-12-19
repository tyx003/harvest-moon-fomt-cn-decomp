#include "prelude.h"
#undef EC
extern u8 D_080E6C88[], D_080E7894[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E6C88[],D_080E7894[];
void func_08009520(void *,i32);
i32 func_080D0C9E(i32,i32);
void *func_0804EBA4(void *p,i32 a,i32 b,i16 c,i32 d,i32 e) {
*(i32*)p=0; *(i32*)((u8*)p+4)=0; *(void**)((u8*)p+8)=D_080E6C88;
*(i32*)((u8*)p+12)=a; *(i32*)((u8*)p+16)=b; *(i16*)((u8*)p+20)=c; *(i16*)((u8*)p+22)=d; *(i32*)((u8*)p+24)=e; return p;
}
void func_0804EBC8(void *p,i32 a);
void func_0804EC44(void *p,i32 a);
void WriteDecimalTiles1x2(i32 arg0,i16 *arg1,u32 arg2,i32 pal,i32 stride);
