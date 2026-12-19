#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *func_080D2FF8(u8 *a,u8 *b,i32 n) {
 i32 count=n-1;
 if(n!=0) {
 do { u8 x=*b; u8 y=*a; a++; b++; if(x!=y)return b-1; } while(--count!=-1);
 }
 return 0;
}
i32 sub_080D3994(void *a,void *b,u32 n);
