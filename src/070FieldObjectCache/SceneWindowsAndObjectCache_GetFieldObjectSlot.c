/* HMcn semantic names: generated ABI aliases */
#define SceneWindowsAndObjectCache_GetFieldObjectSlot func_0801FA88
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void **slots(void *p) { return (void **)((u8 *)p + 8); }
void *SceneWindowsAndObjectCache_GetFieldObjectSlot(void *p, i32 i) {
    void **slot = slots(p) + i;
    return *slot;
}

void func_0801FA7C(i8 *p);

i32 func_0801FA74(void *p, i32 i);

i32 func_0801FA70(void *p, i32 i);
