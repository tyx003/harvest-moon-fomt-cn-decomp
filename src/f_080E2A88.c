/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080E2618(void *a, i32 b);
void func_080CFAE4(void *a);
void func_0807532C(void *a, i32 b);
void func_0803C564(void *a, i32 b);
void func_08050A98(void *a, i32 b);
void func_080D30CC(void *a, i32 b, i32 c);
void SceneContext_Destroy(void *a, i32 b);

void func_080E2A88(u8 *arg0, i32 arg1) {
    u8 *p = arg0 + 0x1DC;

    if (*(i32 *)(p + 8) != 0) {
        func_080E2618(p, *(i32 *)(*(u8 **)(p + 4) + 4));
        *(u8 **)(*(u8 **)(p + 4) + 8) = *(u8 **)(p + 4);
        *(u8 **)(*(u8 **)(p + 4) + 4) = NULL;
        *(u8 **)(*(u8 **)(p + 4) + 12) = *(u8 **)(p + 4);
        *(i32 *)(p + 8) = 0;
    }
    if (*(u8 **)(p + 4) != NULL) {
        func_080CFAE4(*(u8 **)(p + 4));
    }
    {
        u8 **vec = (u8 **)(arg0 + 0x1CC);
        u8 *end = vec[1];
        u8 *first = vec[0];
        u8 *p20 = arg0 + 0x20;
        u8 *p1C = arg0 + 0x1C;
        u8 *p18 = arg0 + 0x18;

        while (first != end) {
            first += 0x1C;
        }
        if (vec[0] != NULL) {
            func_080CFAE4(vec[0]);
        }
        *(i32 *)(arg0 + 0x19C) = (i32)(D_080E4E68);
        *(i32 *)(arg0 + 0x28) = (i32)(D_080E4E68);
        func_0807532C(p20, 2);
        func_0803C564(p1C, 2);
        func_08050A98(p18, 2);
    }
    {
        u8 *obj = *(u8 **)(arg0 + 0xC);
        if (obj != NULL) {
            func_080D30CC(obj, 3, *(i32 *)(*(u8 **)obj + 8));
        }
    }
    SceneContext_Destroy(arg0, arg1);
}
