/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 IntrusiveTaskList_Append(void*,void*); i32 func_0804EE6C(void*);
void func_08050128(u8 *p){
i32 n=*(i32*)(p+8);u8 *q;i32 v;
if(n==0){func_0804EE6C(p+0xD0);v=*(i32*)(p+4);q=p+0x20;if(v!=1)IntrusiveTaskList_Append(q,p+0x130);IntrusiveTaskList_Append(q,p+0x148);p[12]=n;}
v=*(i32*)(p+8);if(v>=0){if(v<=2)*(i32*)(p+8)=1;}
}
