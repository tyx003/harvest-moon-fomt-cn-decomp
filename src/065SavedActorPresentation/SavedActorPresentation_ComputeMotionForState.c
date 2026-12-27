#define SavedActorPresentation_ComputeMotionForState func_08020EC4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0680(i32,i32);
typedef struct { i32 a,b; } Pair;
i32 SavedActorPresentation_ComputeMotionForState(u8 *object, u32 index)
{
 Pair result,copy; i16 *rect; i32 size,out; void *arg;
 switch(index){
 default: case 0: case 3: case 4: case 5: case 6: case 7: case 8: case 9: case 10: case 11: out=0;break;
 case 1:out=0x8000;break;
 case 2:out=0x10000;break;
 case 12:
 result=((Pair (*)(void *))(*(void **)(*(u8 **)(object+0x14)+0xC)))(object);
 copy=result;rect=(i16*)&copy;size=16;
 switch(object[0x20]){default:break;case 0:case 1:size+=rect[3]-rect[1];break;case 2:case 3:size+=rect[2]-rect[0];break;}
 out=func_080D0680(size<<16,30);break;
 }
 return out;
}
