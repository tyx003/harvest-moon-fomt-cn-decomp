#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D2FB8(i32,i32,i32);
i32 func_080D3028(i32,i32,i32);
i32 func_080D308C(i32 a,i32 b,i32 c) {
 i32 result; u8 i;
 for(i=0;i<3;i++) {
 func_080D2FB8(a,b,c);
 result=func_080D3028(a,b,c);
 if(result==0) break;
 }
 return result;
}
u8 *func_080D2FF8(u8 *a,u8 *b,u32 n);
i32 sub_080D3994(void *a,void *b,u32 n);
