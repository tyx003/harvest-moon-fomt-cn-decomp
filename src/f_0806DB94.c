/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 SceneContext_GetInput(void *object);
i32 SceneContext_GetResourceQueue(void *object);
i32 SceneContext_GetDisplayRegs(void *object);
i32 SceneContext_GetTaskQueue(void *object);
i32 SceneContext_GetEvents(void *object);
i32 func_08050AC8(i32 a0, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, u8 *a6);
void func_08050AE8(i32 a0);
void func_08050B00(i32 a0);
i32 func_08050B7C(i32 a0);
void func_08050BBC(i32 a0, void *a1, void *a2, void *a3, i32 a4, i32 a5, i32 a6);
extern u8 D_080FB624[], D_080FB634[], D_080FB63C[];

void func_0806DB94(u8 *obj) {
    i32 b;
    i32 v;
    i16 *p;
    i16 *q;
    i32 t;

    i32 a1,a2,a3,a4,a5;
    u8 *slot;
    b = *(i32 *)(obj + 0x0C);
    a1=SceneContext_GetInput(obj); a2=SceneContext_GetResourceQueue(obj); a3=SceneContext_GetDisplayRegs(obj); a4=SceneContext_GetTaskQueue(obj);
    a5=SceneContext_GetEvents(obj); slot=obj+0x10;
    v=func_08050AC8(b,a1,a2,a3,a4,a5,slot);
    switch (v) {
    case 0:
        p = (i16 *)(obj + 0x27E);
        if (p[0] == 0) {
            func_08050AE8(*(i32 *)(obj + 0x0C));
            p[0] = 3;
        } else {
            p[0] = 2;
        }
        break;
    case 1:
        break;
    case 2:
        break;
    case 3:
        q = (i16 *)(obj + 0x27E);
        if (q[0] == 5) {
            func_08050B00(*(i32 *)(obj + 0x0C));
            q[0] = 1;
        } else if (q[0] == 4) {
            t = func_08050B7C(*(i32 *)(obj + 0x0C));
            q[0] = 5;
            if (t == 1) {
                *(u16 *)(obj + 0x280) = 0;
            } else if (t == 2) {
                *(u16 *)(obj + 0x280) = 1;
            }
        } else if (q[0] == 3) {
            i32 zero = 0;
            q[0] = 5;
            func_08050BBC(*(i32 *)(obj + 0x0C), D_080FB624, D_080FB634, D_080FB63C, zero, zero, zero);
            q[0] = 4;
        }
        break;
    case 4:
        break;
    case 5:
        break;
    case 6:
        break;
    }
}
