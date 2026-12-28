#define InventoryItemRank_AccumulateMappedRank func_08024450
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DB10(i32);
i32 InventoryItemRank_AccumulateMappedRank(i32 limit,i32 id){i32 v;switch(func_0800DB10(id)){case 0x20:v=0;break;case 0x21:v=1;break;case 0x22:v=2;break;case 0x23:v=3;break;case 0x24:v=4;break;case 0x25:case 0x26:v=5;break;case 0x27:v=6;break;default:return limit;}if((u32)v>(u32)limit)limit=v;return limit;}
