#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Checks whether a packed two-bit condition threshold is at most the final decimal digit. */
u32 func_080D0692(void*,i32);u32 func_080D0706(void*,i32);
typedef struct {u32 a:2;u32 b:2;u32 c:2;u32 d:2;} __attribute__((packed)) PackedConditionThresholds;
i32 func_08079E54(u8 *ui,void *encodedCondition) {
u32 threshold; i32 matches;
matches=0;
switch(func_080D0692(encodedCondition,10)) {
case 0:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ac))->a;break;
case 1:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ac))->b;break;
case 2:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ac))->c;break;
case 3:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ac))->d;break;
case 4:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ad))->a;break;
case 5:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ad))->b;break;
case 6:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ad))->c;break;
case 7:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ad))->d;break;
case 8:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ae))->a;break;
case 9:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ae))->b;break;
case 10:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ae))->c;break;
case 11:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ae))->d;break;
case 12:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21af))->a;break;
case 13:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21af))->b;break;
case 14:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21af))->c;break;
case 15:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21af))->d;break;
case 16:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b0))->a;break;
case 17:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b0))->b;break;
case 18:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b0))->c;break;
case 19:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b0))->d;break;
case 20:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b1))->a;break;
case 21:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b1))->b;break;
case 22:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b1))->c;break;
case 23:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b1))->d;break;
case 24:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b2))->a;break;
case 25:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b2))->b;break;
case 26:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b2))->c;break;
case 27:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b2))->d;break;
case 28:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b3))->a;break;
case 29:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b3))->b;break;
case 30:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b3))->c;break;
case 31:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b3))->d;break;
case 32:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ab))->d;break;
case 33:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b4))->a;break;
case 34:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b4))->b;break;
case 35:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21b4))->c;break;
case 36:threshold=((PackedConditionThresholds*)(*(u8**)(ui+8)+0x21ab))->c;break;
default:threshold=0;break;
}
if(threshold<=func_080D0706(encodedCondition,10))matches=1;
return matches;
}
