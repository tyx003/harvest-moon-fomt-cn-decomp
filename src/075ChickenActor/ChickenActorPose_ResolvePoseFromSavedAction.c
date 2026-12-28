#define ChickenActorPose_ResolvePoseFromSavedAction func_080226E4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_08022738(void *p,i32 i);
i32 ChickenActorPose_ResolvePoseFromSavedAction(void *p) {
 void *q=F(p,void *,0x34); i32 v;
 switch(F(q,i32,0x24)) {
 case 0: return F(q,u8,0x2A);
 case 1: return (F(q,u8,0x2A)&0x7F) ? 4 : 1;
 default: return 0;
 }
}
