#define HarvestSpriteActor_CreateSpriteController func_08033814
#define HarvestSpriteController_Construct func_080347A8
#include "prelude.h"
/* ABI: func_080005D4 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_080005D4();
void * HarvestSpriteController_Construct(void *, void *);
void func_0805E5A4(void *, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct S94 { u8 pad[0x84]; i8 a; u8 b; i8 c; i8 d; u8 e; u8 g; u8 f:2; };
void *HarvestSpriteActor_CreateSpriteController(void *arg0) {
    i32 seq;
    struct S94 *p;
    p = (struct S94 *)HarvestSpriteController_Construct((void *)func_080005D4(0xD4), arg0);
    seq = -1;
    switch (*((u8 *)arg0 + 0x40)) {
    case 2:
        seq = 8;
        break;
    case 3:
        seq = 5;
        break;
    }
    if (seq >= 0) {
        i32 two = 2;
        func_0805E5A4((u8 *)p + 0x70, seq);
        p->a = 1;
        p->c = 0;
        p->d = 1;
        p->f = two;
    }
    return p;
}
