#include "prelude.h"
#define FarmingTutorialActor_CreateActor func_0802BFA4
#define FarmingTutorialSpriteController_SetItemResourceAndIndex func_0802BFBC
#define FarmingTutorialSpriteController_SetActorResource func_0802BFF8
#define FarmingTutorialSpriteController_SetItemResource func_0802C030
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
void func_0805E594(void *,i32,i32);
void *func_080005D4(i32);
i32 sub_0802B9D4(void*,i32);
i32 FarmingTutorialActor_CreateActor(i32 p);
void FarmingTutorialSpriteController_SetActorResource(u8*p,i32 a);
void FarmingTutorialSpriteController_SetItemResource(u8*p,i32 a){void *q=**(void ***)p; i32 v=(*(i32(**)(void*))((u8*)*(void**)q+100))(q);u8*t;func_0805E594(p+0xB4,v,a);t=p+0xC8;reset(t,0);}
void FarmingTutorialSpriteController_SetItemResourceAndIndex(u8*p,i32 a);
