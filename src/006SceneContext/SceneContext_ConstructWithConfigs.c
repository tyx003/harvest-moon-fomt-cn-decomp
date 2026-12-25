/* HMcn semantic names: generated ABI aliases */
#define SceneContext_ConstructWithConfigs func_08008620
#define SceneContext_AuxiliaryContainerConstruct func_08008988
#define InputManager_Construct func_080091AC
#define DisplayBuffer_Init func_080096B8
#define OamBuffer_Init func_0800974C
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32 size);
void InputManager_Construct(void *p, u16 a, u16 b);
void DisplayBuffer_Init(void *p);
void OamBuffer_Init(void *p, u8 a, u8 b);
void SceneContext_AuxiliaryContainerConstruct(void *p);

extern u32 D_080E5B4C[];
extern u32 D_080E5C00[];
extern u32 D_080E5C24[];

void *SceneContext_ConstructWithConfigs(u8 *arg0, u16 *arg1, u8 *arg2) {
    u8 *p;
    u8 *q;
    u8 *n;
    u32 *q2;
    u16 v;
    u16 dummy[2];

    *(u32 *)(arg0 + 4) = (u32)D_080E5B4C;
    p = func_080005D4(0x4B0);
    InputManager_Construct(p, arg1[0], arg1[1]);
    *(u32 *)(p + 0x24) = 0;
    *(u32 *)(p + 0x28) = 0;
    q2 = (u32 *)(p + 0x2C);
    q2[1] = 0;
    DisplayBuffer_Init(q2 + 2);
    OamBuffer_Init(p + 0x8C, arg2[0], arg2[1]);
    SceneContext_AuxiliaryContainerConstruct(p + 0x490);
    q = p + 0x494;
    *(u32 *)(q + 0) = 0;
    *(u32 *)(q + 4) = 0;
    *(u32 *)(q + 8) = (u32)D_080E5C00;
    n = p + 0x4A4;
    *(u32 *)(q + 0xC) = (u32)n;
    *(u32 *)(n + 0) = 0;
    *(u32 *)(n + 4) = 0;
    *(u32 *)(n + 8) = (u32)D_080E5C24;
    *(u32 *)(q + 0x10) = (u32)(p + 0x4A0);
    *(u32 *)(q + 0x14) = (u32)n;
    v = *(u16 *)(p + 0x38);
    v |= 8;
    *(u16 *)(p + 0x38) = v;
    REG_DISPSTAT = v;
    *(u32 *)arg0 = (u32)p;
    while (0) {
        dummy[0] = 0;
        dummy[1] = 0;
    }
    return arg0;
}
