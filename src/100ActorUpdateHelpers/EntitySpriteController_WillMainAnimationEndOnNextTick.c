#define EntitySpriteController_WillMainAnimationEndOnNextTick func_080327EC
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0805E5D8(void*);i32 EntitySpriteController_WillMainAnimationEndOnNextTick(u8*p){return func_0805E5D8(p+48);}
