/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080936C0 (matched), with its names changed by decompdecomp */
u32 SceneContext_InputGetNewKeys(void);

i32 func_08093810(void)
{
    if ((u16)SceneContext_InputGetNewKeys() & 2)
        return 1;
    return 0;
}
