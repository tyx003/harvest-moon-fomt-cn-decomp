#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080E2CA4(void *,i32);void func_080CDBD4(void *);
i32 func_08000578(void *,i32);i32 func_080D3368(void **,i32,i32);
void func_0808A754(void *p,i32 a){*(u32 *)((u8 *)p+4)=0x080E7198;func_080E2CA4(p,a);}
typedef struct {u32 a,vt;i32 base;u8 pad[0x8c];u8 flag;u8 pad2[0x63];i32 x,y,z,state;} O8AB;
void *func_0808A704(O8AB *p);
void func_0808A6A8(void *p,i32 a);
u8 func_0808B58A(i32 a,u8 b);
