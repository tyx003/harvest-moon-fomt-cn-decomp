#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D98(void *,i32);
void func_080809CC(void *p,i32 a);
void func_08000578(void *,i32);
void func_080D3368(void *,i32,i32);
void func_0808096C(void *p,i32 a);
void func_0808093C(void *p,i32 a);
extern i32 D_080FE184[][2]; extern u8 D_080FE1FC[];
void func_0800DF30(void *,i32); i32 func_0800DFB4(void *); void func_080CA3FC(i32,i32);
void func_08080C80(i32 p,i32 i) { i32 tmp;
if(i!=10) { func_0800DF30(&tmp,D_080FE184[i][0]); func_080CA3FC(p,func_0800DFB4(&tmp)); }
else func_080CA3FC(p,(i32)D_080FE1FC);
}
