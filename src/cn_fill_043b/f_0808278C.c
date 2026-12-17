#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D98(void *,i32);
i32 func_08000578(void *,i32);
void func_0800DB0C(void *,i32);
i32 func_0800DB6C(void *);
void func_080CA3FC(i32,i32);
void func_08081DC8(void *p,i32 a);
typedef struct {i32 a,b,c,type,value;} Entry82;
void func_0808278C(i32 p,i32 i){
Entry82 e; u8 v; Entry82 *q=&((Entry82 *)0x080FE6A0)[i]; e=*q;
switch(e.type){case 1: func_0800DB0C(&v,q->a);func_080CA3FC(p,func_0800DB6C(&v));break;
case 0:case 2:case 3: func_080CA3FC(p,e.value);break;}
}
void func_08083664(void *p,i32 a);
void func_080837C4(void *p,i32 a);
