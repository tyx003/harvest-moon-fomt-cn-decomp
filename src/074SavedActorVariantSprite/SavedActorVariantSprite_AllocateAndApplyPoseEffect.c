#define SavedActorVariantSprite_Construct func_0802203C
#define SavedActorVariantSprite_AllocateAndApplyPoseEffect func_080220DC
#include "prelude.h"
/* ABI: func_080005D4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_080005D4();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805E5A4(void *,i32);
void *SavedActorVariantSprite_Construct(void *,void *,i32);
i32 func_0809B648(void *);
struct S235 {u8 pad[0x84]; i8 a;u8 b;i8 c,d;u8 e,g;u8 f:2;};
void *SavedActorVariantSprite_AllocateAndApplyPoseEffect(u8 *a) {
struct S235 *p; void *result;
p=SavedActorVariantSprite_Construct((void *)func_080005D4(0x8C),a,func_0809B648(*(void **)(a+0x34)));
result=p;
if(a[0x3c]==4) {
i32 two=2;
func_0805E5A4((u8 *)p+0x70,8);
p->a=1;p->c=0;p->d=1;p->f=two;
}
return result;
}
