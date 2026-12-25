/* HMcn semantic names: generated ABI aliases */
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define SceneController_Construct func_08011DA4
#include "prelude.h"
#include "gbaio.h"
typedef volatile u16 vu16;
typedef volatile u32 vu32;

typedef struct { u32 a, b, c; } Rec;
typedef struct { Rec r; u32 pad[2]; } Buf;

void *__builtin_new(i32 size);
void sub_080096C4(void *p);
void sub_08008994(void *p);
void SoundManager_Unresolved_08008B5C(void *p, i32 n);
void sub_0803F8B4(void *a, void *b);

extern u8 D_080E52A4[], D_080E5048[], D_080E5C00[], D_080E5C24[];

void *SceneController_Construct(void *obj, i32 arg1, Rec *arg2)
{
    volatile u32 unused[2];
    u8 *p;
    u8 *SceneController_Construct;
    u8 *node;
    u8 *t;
    u16 v;

    *(u32 *)obj = (u32)D_080E52A4;
    p = __builtin_new(0xF8);
    *(u32 *)(p + 0xF4) = (u32)D_080E5048;
    *(u32 *)p = 0;
    *(u32 *)(p + 4) = 0;
    t = p + 8;
    *(u32 *)(t + 4) = 0;
    sub_080096C4(t + 8);
    sub_08008994(p + 0x68);
    SceneController_Construct = p + 0x6C;
    *(u32 *)SceneController_Construct = 0;
    *(u32 *)(SceneController_Construct + 4) = 0;
    *(u32 *)(SceneController_Construct + 8) = (u32)D_080E5C00;
    node = p + 0x7C;
    *(u32 *)(SceneController_Construct + 0xC) = (u32)node;
    *(u32 *)(p + 0x7C) = 0;
    *(u32 *)(node + 4) = 0;
    *(u32 *)(node + 8) = (u32)D_080E5C24;
    *(u32 *)(SceneController_Construct + 0x10) = (u32)(p + 0x78);
    *(u32 *)(SceneController_Construct + 0x14) = (u32)node;
    *(void **)(p + 0x88) = obj;
    *(i32 *)(p + 0x8C) = arg1;
    *(Rec *)(p + 0x90) = *arg2;
    *(u32 *)(p + 0xA0) = 0;
    *(u32 *)(p + 0xA4) = 0;
    *(u32 *)(p + 0xA8) = 0;
    *(u32 *)(p + 0xAC) = 0;
    *(u32 *)(p + 0xB0) = 0;
    *(u32 *)(p + 0xB4) = 0;
    *(u32 *)(p + 0xB8) = 0;
    SoundManager_Unresolved_08008B5C(p + 0xBC, 0);
    SoundManager_Unresolved_08008B5C(p + 0xC0, 1);
    SoundManager_Unresolved_08008B5C(p + 0xC4, 2);
    SoundManager_Unresolved_08008B5C(p + 0xC8, 3);
    SoundManager_Unresolved_08008B5C(p + 0xCC, 4);
    t = p + 0xD0;
    *(u32 *)t = 0;
    *(u32 *)(t + 4) = 0;
    t += 8;
    *(u32 *)(t + 4) = 0;
    t += 0x10;
    *(u8 *)t = 0;
    t += 2;
    *(u8 *)t = 0;
    t += 6;
    *(u32 *)t = 0;
    v = *(u16 *)(p + 0x14);
    v = v | 8;
    *(u16 *)(p + 0x14) = v;
    REG_DISPSTAT = v;
    *(void **)((u8 *)obj + 4) = p;
    sub_0803F8B4((u8 *)(*(u32 *)(MEM_IWRAM + 0x40C)) + 8, obj);
    return obj;
}
