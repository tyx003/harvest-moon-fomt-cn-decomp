/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(i32);                          /* extern */
i32 SceneContext_Destroy(void *, i32);                  /* extern */
void IntrusiveTaskList_NodeDestroy(void *, i32);                     /* extern */
i32 func_08050A98(i32, i32);                     /* extern */
i32 func_080D30CC(void **, i32, i32);            /* extern */
i32 func_080E46CC(i32, i32);                     /* extern */

/* Destroy the owned resources and finish the base object's destruction. */
void func_080E44E8(void *self, i32 flags) {
    i32 ownedWindow;
    void **ownedSpecial;
    void **owned8;
    void **owned7;
    void **owned6;
    void **owned5;
    void **owned4;
    void **owned3;
    void **owned2;
    void **owned1;

    func_080E46CC((i32)self + 0x5B0, 2);
    IntrusiveTaskList_NodeDestroy(self + 0x594, 2);
    IntrusiveTaskList_NodeDestroy(self + 0x588, 2);
    func_08000608(*(i32 *)((u8 *)self + 0x554));
    func_08000608(*(i32 *)((u8 *)self + 0x550));
    func_08000608(*(i32 *)((u8 *)self + 0x52C));
    func_08000608(*(i32 *)((u8 *)self + 0x528));
    func_08000608(*(i32 *)((u8 *)self + 0x504));
    func_08000608(*(i32 *)((u8 *)self + 0x500));
    func_08000608(*(i32 *)((u8 *)self + 0x4DC));
    func_08000608(*(i32 *)((u8 *)self + 0x4D8));
    func_08000608(*(i32 *)((u8 *)self + 0x4B4));
    func_08000608(*(i32 *)((u8 *)self + 0x4B0));
    func_08000608(*(i32 *)((u8 *)self + 0x48C));
    func_08000608(*(i32 *)((u8 *)self + 0x488));
    func_08000608(*(i32 *)((u8 *)self + 0x464));
    func_08000608(*(i32 *)((u8 *)self + 0x460));
    ownedSpecial = *(void ***)((u8 *)self + 0x43C);
    if (ownedSpecial != NULL) {
        func_080D30CC(ownedSpecial, 3, *(i32 *)(*(void **)((u8 *)ownedSpecial + 8) + 0xC));
    }
    owned8 = *(void ***)((u8 *)self + 0x438);
    if (owned8 != NULL) {
        func_080D30CC(owned8, 3, *(i32 *)((u8 *)*owned8 + 8));
    }
    owned7 = *(void ***)((u8 *)self + 0x434);
    if (owned7 != NULL) {
        func_080D30CC(owned7, 3, *(i32 *)((u8 *)*owned7 + 8));
    }
    owned6 = *(void ***)((u8 *)self + 0x430);
    if (owned6 != NULL) {
        func_080D30CC(owned6, 3, *(i32 *)((u8 *)*owned6 + 8));
    }
    owned5 = *(void ***)((u8 *)self + 0x42C);
    if (owned5 != NULL) {
        func_080D30CC(owned5, 3, *(i32 *)((u8 *)*owned5 + 8));
    }
    owned4 = *(void ***)((u8 *)self + 0x428);
    if (owned4 != NULL) {
        func_080D30CC(owned4, 3, *(i32 *)((u8 *)*owned4 + 8));
    }
    owned3 = *(void ***)((u8 *)self + 0x424);
    if (owned3 != NULL) {
        func_080D30CC(owned3, 3, *(i32 *)((u8 *)*owned3 + 8));
    }
    owned2 = *(void ***)((u8 *)self + 0x420);
    if (owned2 != NULL) {
        func_080D30CC(owned2, 3, *(i32 *)((u8 *)*owned2 + 8));
    }
    owned1 = *(void ***)((u8 *)self + 0x41C);
    if (owned1 != NULL) {
        func_080D30CC(owned1, 3, *(i32 *)((u8 *)*owned1 + 8));
    }
    ownedWindow = *(i32 *)((u8 *)self + 0x418);
    if (ownedWindow != 0) {
        func_08050A98(ownedWindow, 3);
    }
    SceneContext_Destroy(self, flags);
}
