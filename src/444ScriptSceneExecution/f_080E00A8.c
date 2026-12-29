/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#define ScreenFade_StateDestroy func_0800932C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E6B48[], D_080E6B54[], D_080E6B68[];

void func_080CFAE4(void *ptr);
void ScreenFade_StateDestroy(void *ptr, i32 flags);
void func_08050A98(void *ptr, i32 flags);
void func_080D30CC(void *ptr, i32 flags, void *val);
/* ABI: func_080D30CC is the _call_via_r2 veneer; arguments pass through in r0-r2. Casts below keep this TU target signature. */
void func_0803EB3C(void *ptr, i32 flags);
void SceneContext_Destroy(void *ptr, i32 flags);
void func_080007EC(void *obj, i32 arg1);

void func_080E00A8(i32 *obj, i32 arg1) {
    void *v;
    void **q;

    obj[2] = (i32)D_080E6B48;
    obj[0xD6] = (i32)D_080E6B54;
    obj[0] = (i32)D_080E6B68;

    v = *(void **)(obj + 0xE2);
    if (v != NULL)
        func_080CFAE4(v);

    v = *(void **)(obj + 0xDC);
    if (v != NULL)
        ScreenFade_StateDestroy(v, 3);

    v = *(void **)(obj + 0xDB);
    if (v != NULL)
        func_08050A98(v, 3);

    q = *(void **)(obj + 0xDA);
    if (q != NULL)
        func_080D30CC(q, 3, (void *)(*(i32 *)((u8 *)*q + 8)));

    q = *(void **)(obj + 0xD7);
    if (q != NULL)
        func_080D30CC(q, 3, (void *)(*(i32 *)((u8 *)*q + 8)));

    func_0803EB3C((u8 *)obj + 0xC, 0);
    SceneContext_Destroy((u8 *)obj + 4, 0);
    func_080007EC(obj, arg1);
}
