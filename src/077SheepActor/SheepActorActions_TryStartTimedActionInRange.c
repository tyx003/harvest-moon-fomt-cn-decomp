#define SheepActorActions_TryStartTimedActionInRange func_08023E64
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 x,y; } P240;
typedef struct {u32 id:10; i32 x:16; i32 y:16;} __attribute__((packed,aligned(2))) R240;
i32 func_0801FDAC(void); i32 sub_0809B258(void*); i32 sub_0809B534(void*); i32 Animal_GetAgeFlag(void*); i32 IsPregnant__C10BarnAnimal(void*); void func_0809B390(void*,P240*); u32 func_080AB1C0(i32); i32 func_08023DB4(u8*); void func_08023D44(u8*,i32,u8);
void SheepActorActions_TryStartTimedActionInRange(u8 *obj,R240 *rec){
i32 q,rad; P240 val; i32 limit; i32 tmp;
if(rec->id != *(u16*)(obj+4))return;
if((IsPregnant__C10BarnAnimal(*(void**)(obj+0x34))<<24)!=0)return;
q=sub_0809B258(*(void**)(obj+0x34)); rad=func_0801FDAC();
{ i32 ex=*(i16*)(obj+10); i32 dx=rec->x-ex; i32 ey=*(i16*)(obj+14); i32 dy=rec->y-ey;
if(dx*dx+dy*dy>rad*rad)return;}
if((Animal_GetAgeFlag(*(void**)(obj+0x34))<<24)!=0)limit=30;
else{tmp=sub_0809B534(*(void**)(obj+0x34))<<24;limit=100;if(tmp!=0)limit=70;}
if(func_080AB1C0(100)>=limit)return;
val.x=(u16)(((u32)sub_0809B258(*(void**)(obj+0x34))*960>>8)+480);
func_0809B390(*(void**)(obj+0x34),&val);
func_08023D44(obj,func_08023DB4(obj),*(u8*)(obj+32));
}
