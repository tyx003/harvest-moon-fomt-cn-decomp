#include "prelude.h"
#define EntitySpriteController_SetAuxiliaryOffsetGroup func_08032888
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E5A4(void *, i32);
void func_08032898(u8 *p, i32 seq);
void EntitySpriteController_SetAuxiliaryOffsetGroup(u8 *p, u32 v) { u32 x,mask,y; p+=0x8a; x=v<<2; y=*p; mask=3; mask &= y; *p=mask|x; }
