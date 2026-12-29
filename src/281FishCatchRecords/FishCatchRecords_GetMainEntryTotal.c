#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 count; u32 best;} CounterEntry;
i32 func_0809C7D0(CounterEntry *base,u32 index,u32 value);
u32 FishRecordGetCount(CounterEntry *base,u32 index);
u32 func_0809C824(CounterEntry *base) {
u32 sum=0; u32 i;
for(i=8;i<=0x3A;i++){sum+=base[i].count;if(sum>=1000000000U)sum=1000000000;}
return sum;
}
