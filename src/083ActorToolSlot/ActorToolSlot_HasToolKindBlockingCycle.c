#define ActorToolSlot_HasToolKindBlockingCycle func_080256D8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 func_0800DC14(void *p);
i32 func_0800DBF0(void *p);
i32 func_0800DB10(u8 *p);
u8 func_0800E530(u8 *a, i32 b);

i32 ActorToolSlot_HasToolKindBlockingCycle(u8 *obj)
{
    u8 stack;
    u8 *base = *(u8 **)(obj + 0x38);

    if (func_0800DC14(base + 0x5C))
        return 0;

    stack = func_0800E530(*(u8 **)(obj + 0x38), func_0800DBF0(base + 0x5C));

    switch (func_0800DB10(&stack)) {
    case 5:
    case 13:
    case 21:
    case 29:
    case 37:
    case 45:
        return 1;
    }
    return 0;
}
