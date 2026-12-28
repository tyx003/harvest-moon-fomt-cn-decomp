#include "prelude.h"
#define FarmingTutorialSpriteController_SetItemResourceAndIndex func_0802BFBC
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E594(void*,i32,i32);
static inline void reset(u8*t,i32 z,i32 a){*t=1;t+=2;*t=z;t++;*t=1;t++;*(u16*)t=a;}
void FarmingTutorialSpriteController_SetItemResourceAndIndex(u8*p,i32 a){void*q=**(void***)p;i32 v=(*(i32(**)(void*))((u8*)*(void**)q+100))(q);func_0805E594(p+0xB4,v,a);reset(p+0xC8,0,a);}
