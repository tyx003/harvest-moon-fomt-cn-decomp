#include "prelude.h"
#define PlayerSpriteController_SetActorResource func_08031CC4
#undef EC
void func_0802BFF8(u8 *object, i32 value);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0802BFF8 (matched), with its names changed by decomp.wtf */
static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
void func_0805E594(void *,i32,i32);
void *func_080005D4(i32);
i32 func_0802B754(void*,i32);
i32 func_0802BFA4(i32 p);
void PlayerSpriteController_SetActorResource(u8*p,i32 a){void *q=**(void ***)p; i32 v=(*(i32(**)(void*))((u8*)*(void**)q+104))(q);u8*t;func_0805E594(p+0xB4,v,a);t=p+0xC8;reset(t,0);}
void func_0802C030(u8*p,i32 a);
void func_0802BFBC(u8*p,i32 a);
