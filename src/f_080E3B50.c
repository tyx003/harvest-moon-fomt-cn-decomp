#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080CFCC8(i32,i32);
void func_080D30CC(void*,i32,void*);
void func_080007EC(void*,i32);
void func_080DBD30(void*,void*);
void func_080CFAE4(void*);
void func_080A45A4(void*,i32);
void func_080E3224(i32 unused,i32 a,i32 b);
u32 *func_080E2B38(u32 *first,u32 *last,u32 *value);
void func_080E39A8(void *p,i32 flags);
void func_080E39D0(void *p);
void func_080E3B50(void *p,i32 flags){void **q=(void**)((u8*)p+0xA4);if(q[2]){func_080DBD30(q,((void**)q[1])[1]);((void**)q[1])[2]=q[1];((void**)q[1])[1]=0;((void**)q[1])[3]=q[1];q[2]=0;}if(q[1])func_080CFAE4(q[1]);func_080A45A4(p,flags);}
