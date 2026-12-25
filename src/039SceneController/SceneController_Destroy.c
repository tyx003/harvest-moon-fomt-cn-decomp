/* HMcn semantic names: generated ABI aliases */
#define SceneController_Destroy func_08011EB8
#include "prelude.h"

extern u8 *D_0300040C;
extern u8 D_080E52A4[];
extern void func_0803F520(void *);
extern void func_080007EC(void *, void *);
extern void _call_via_r2(void *, i32, void *);

void SceneController_Destroy(u32 *p, void *arg) {
    *p = (u32)D_080E52A4;
    func_0803F520(D_0300040C + 8);
    if (p[1]) {
        _call_via_r2((void *)p[1], 3, *(void **)(*(u32 *)(p[1] + 0xF4) + 8));
    }
    func_080007EC(p, arg);
}
