#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809C804(void *base) {
u32 *p; i32 result; u32 i;
result=1; i=8; p=(u32 *)((u8 *)base+0x40);
do {if (*p==0) result=0; p+=2; i++;} while(i<=0x3A);
return result;
}
u32 SumTrackedCountsCapped(void *base);
i32 func_0809C7D0(void *base,i32 index,u32 value);
u32 FishRecordGetCount(void *base,i32 index);
