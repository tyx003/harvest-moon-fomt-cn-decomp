#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080758E4(void *,i16);
i32 func_08074F90(i32,i32,i32,i32,i32);
extern i32 D_080FB8B8[][2];
void func_08075A14(void *p,i32 a);
void func_080752EC(i32 a,i32 b,i32 c,i32 i) { i32 *p=D_080FB8B8[i]; func_08074F90(a,b,c,p[0],p[1]); }
