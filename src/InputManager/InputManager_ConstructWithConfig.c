/* HMcn semantic names: generated ABI aliases */
#define InputManager_InitFromValue func_08009184
#define InputManager_ConstructWithConfig func_0800922C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *InputManager_InitFromValue(void *, i32);

void *InputManager_ConstructWithConfig(void *arg0, u16 arg1, u16 arg2, i32 arg3) {
    volatile i32 dead;
    u16 t;
    i32 z;
    u16 *p;
    u16 *end;
    InputManager_InitFromValue(arg0, arg3);
    t = *(u16 *)((u8 *)arg0 + 4);
    z = 0;
    *(u16 *)((u8 *)arg0 + 8) = t;
    *(u16 *)((u8 *)arg0 + 0xA) = arg1;
    *(u16 *)((u8 *)arg0 + 0xC) = arg2;
    dead = z;
    p = (u16 *)((u8 *)arg0 + 0x0E);
    end = (u16 *)((u8 *)arg0 + 0x22);
    while (p != end) {
        *p = 0;
        p++;
    }
    return arg0;
}

typedef struct { u8 pad[16]; u16 count:10, rest:6; } Cnt9;

void sub_08009B7C(Cnt9 *p, i32 n);
