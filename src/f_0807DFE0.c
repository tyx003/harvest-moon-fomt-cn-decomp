#include "prelude.h"
#undef EC
typedef struct { u32 a,vt; u8 pad[0x69c]; u8 flag; u8 pad2[0x63]; u32 state; u8 flag2; } Object0807D1A8;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C7D98(void *,i32);
i32 func_08000360(i32);
i32 func_0807D92C(i32,i32,i32);
i32 func_080007EC(void *,i32);
i32 func_080D30CC(void **,i32,i32);
void func_080C7990(void *,i32);
void func_0807D960(void *p,i32 a);
void *func_0807DFA0(void *p,i32 *q,i32 a,i32 b);
void func_0807DFE0(void *p,i32 a) {
void **q; void **r;
*(u32 *)p=0x080E7050;
q=*(void ***)((u8 *)p+8);
if(q) func_080D30CC(q,3,*(i32 *)((u8 *)*q+8));
r=*(void ***)((u8 *)p+4);
if(r) func_080D30CC(r,3,*(i32 *)((u8 *)r[1]+8));
func_080007EC(p,a);
}
void *func_0807E03C(Object0807D1A8 *p,i32 a);
