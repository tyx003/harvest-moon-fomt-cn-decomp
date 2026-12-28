#define HarvestSpriteActor_LookupModeAnimation func_08033FDC
#define HarvestSpriteController_Update func_08034834
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080323A0(void *);
i32 UpdateAnimationPlayback(void *);
extern u16 D_080F149C[];
void HarvestSpriteController_Update(void *p);
u16 HarvestSpriteActor_LookupModeAnimation(void *p,i32 i) {return D_080F149C[*((u8 *)p+0x30)*5+i];}
