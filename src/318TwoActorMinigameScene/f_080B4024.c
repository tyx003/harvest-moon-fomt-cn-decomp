/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC

i32 SceneContext_GetInput(void *);
i32 SceneContext_GetDisplayRegs(void *);
i32 SceneContext_GetResourceQueue(void *);
i32 SceneContext_GetTaskQueue(void *);
i32 SceneContext_GetEvents(void *);
void func_08050AC8(i32, i32, i32, i32, i32, i32, void *);

typedef struct {
    u8 pad0[0x708];
    u8 unk708;
    u8 pad1[0x718 - 0x709];
    i32 w718;
    u8 pad2[0xB14 - 0x71C];
    i32 wB14;
    i32 wB18;
    u8 pad3[0xB31 - 0xB1C];
    u8 bB31;
    u8 bB32;
    u8 pad4[0xB3D - 0xB33];
    u8 bB3D;
    u8 bB3E;
    u8 bB3F;
    u8 pad5[0xB58 - 0xB40];
    u8 bB58;
} Obj;

void func_080B4024(Obj *obj) {
    i32 a1, a2, a3, a4, a5, v;
    u8 *end;

    obj->bB31 = 0;
    obj->bB32 = 0;
    obj->wB18 = obj->bB58;
    obj->wB14 = 0;
    obj->bB3D = 0x16;
    obj->bB3E = 0x16;
    obj->bB3F = 0x16;
    v = obj->w718;
    a1 = SceneContext_GetInput(obj);
    a2 = SceneContext_GetResourceQueue(obj);
    a3 = SceneContext_GetDisplayRegs(obj);
    a4 = SceneContext_GetTaskQueue(obj);
    a5 = SceneContext_GetEvents(obj);
    end = &obj->unk708;
    func_08050AC8(v, a1, a2, a3, a4, a5, end);
}
