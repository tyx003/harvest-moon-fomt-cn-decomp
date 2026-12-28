#include "prelude.h"
#define EntitySpriteController_SetMainAnimation func_08032898
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E5A4(void *, i32);
static inline void reset(u8 *q) { u32 zero=0,one=1; *q=one; q+=2; *q=zero; q++; *q=one; }
void EntitySpriteController_SetMainAnimation(u8 *p, i32 seq) { func_0805E5A4(p+0x30,seq); reset(p+0x44); }
