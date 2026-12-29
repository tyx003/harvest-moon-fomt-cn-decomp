#include "prelude.h"

#define DialogueNameResolver_SetStringArgument func_0803B44C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0688(i32,i32);
i32 func_080D099C(void);
void func_0803B208(void *p,i32 x,i32 y);
typedef struct {i32 w[5];} Copy20;
void *func_0803B1E8(void *p,void *src,i32 x,i32 y);
u32 func_080D3330(void*);
void func_080D314C(void*,void*,u32);
void func_080D32E0(void*,void*);
void DialogueNameResolver_SetStringArgument(u8 *p,i32 i,void *src) {
 char buf[24]; u32 n=func_080D3330(src);
 if(n>20)n=20;
 func_080D314C(buf,src,n);buf[n]=0;
 {u8 *q=(u8*)(i*24);q+=(u32)p; func_080D32E0(q+8,buf);}
}
extern u8 D_080E7794[];
void *func_0803B490(i32 *p,i32 *src,i32 v);
