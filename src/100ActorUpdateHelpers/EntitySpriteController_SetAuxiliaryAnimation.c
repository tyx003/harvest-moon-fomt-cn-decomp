#include "prelude.h"
#define EntitySpriteController_SetAuxiliaryAnimation func_08032848
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 mode:2; u32 rest:6; } LocalAnimFlags;
void func_0805E5A4(void *, int);
static inline void reset(u8*t,i32 z){*t=1;t+=2;*t=z;t++;*t=1;}
void EntitySpriteController_SetAuxiliaryAnimation(void *p,int sequence,u8 mode){u8*q=p;int flags;func_0805E5A4(q+0x70,sequence);reset(q+0x84,0);flags=1;if(mode)flags=2;((LocalAnimFlags*)(q+0x8a))->mode=flags;}
