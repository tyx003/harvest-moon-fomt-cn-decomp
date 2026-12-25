/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Destroys the owned UI children and buffers in reverse construction order, then destroys the base object. */
#define FIELD_AT(base, type, offset) (*(type)((i8 *)(base) + (offset)))

i32 func_08000608(i32);                          /* extern */
i32 SceneContext_Destroy(void *, i32);                  /* extern */
void IntrusiveTaskList_NodeDestroy(void *, i32);                     /* extern */
i32 func_08050A98(i32, i32);                     /* extern */
i32 func_080D30CC(void **, i32, i32);            /* extern */
i32 func_080E4ABC(i32, i32);                     /* extern */

void func_080E4788(void *self, i32 flags) {
    i32 *firstBufferCursor;
    i32 *secondBufferCursor;
    i32 dialog;
    void **child1;
    void **child10;
    void **child2;
    void **child3;
    void **child4;
    void **child5;
    void **child6;
    void **child7;
    void **child8;
    void **child9;
    void *firstBufferStart;
    void *secondBufferStart;

    func_080E4ABC((i32)self + 0x83C, 2);
    IntrusiveTaskList_NodeDestroy(self + 0x830, 2);
    IntrusiveTaskList_NodeDestroy(self + 0x824, 2);
    func_08000608(FIELD_AT(self, i32 *, 0x7EC));
    func_08000608(FIELD_AT(self, i32 *, 0x7E8));
    func_08000608(FIELD_AT(self, i32 *, 0x7C4));
    func_08000608(FIELD_AT(self, i32 *, 0x7C0));
    func_08000608(FIELD_AT(self, i32 *, 0x79C));
    func_08000608(FIELD_AT(self, i32 *, 0x798));
    func_08000608(FIELD_AT(self, i32 *, 0x754));
    func_08000608(FIELD_AT(self, i32 *, 0x750));
    func_08000608(FIELD_AT(self, i32 *, 0x72C));
    func_08000608(FIELD_AT(self, i32 *, 0x728));
    firstBufferStart = self + 0x6A4;
    if (firstBufferStart != NULL) {
        firstBufferCursor = self + 0x708;
        if (firstBufferStart != firstBufferCursor) {
            do {
                firstBufferCursor--;
                func_08000608(*firstBufferCursor);
            } while ((self + 0x6A4) != firstBufferCursor);
        }
    }
    func_08000608(FIELD_AT(self, i32 *, 0x6A0));
    secondBufferStart = self + 0x61C;
    if (secondBufferStart != NULL) {
        secondBufferCursor = self + 0x680;
        if (secondBufferStart != secondBufferCursor) {
            do {
                secondBufferCursor--;
                func_08000608(*secondBufferCursor);
            } while ((self + 0x61C) != secondBufferCursor);
        }
    }
    func_08000608(FIELD_AT(self, i32 *, 0x618));
    func_08000608(FIELD_AT(self, i32 *, 0x5F4));
    func_08000608(FIELD_AT(self, i32 *, 0x5F0));
    func_08000608(FIELD_AT(self, i32 *, 0x5CC));
    func_08000608(FIELD_AT(self, i32 *, 0x5C8));
    func_08000608(FIELD_AT(self, i32 *, 0x5A4));
    func_08000608(FIELD_AT(self, i32 *, 0x5A0));
    func_08000608(FIELD_AT(self, i32 *, 0x57C));
    func_08000608(FIELD_AT(self, i32 *, 0x578));
    func_08000608(FIELD_AT(self, i32 *, 0x554));
    func_08000608(FIELD_AT(self, i32 *, 0x550));
    child1 = FIELD_AT(self, void ***, 0x544);
    if (child1 != NULL) {
        func_080D30CC(child1, 3, FIELD_AT(FIELD_AT(child1, void **, 8), i32 *, 0xC));
    }
    child2 = FIELD_AT(self, void ***, 0x540);
    if (child2 != NULL) {
        func_080D30CC(child2, 3, FIELD_AT(*child2, i32 *, 8));
    }
    child3 = FIELD_AT(self, void ***, 0x53C);
    if (child3 != NULL) {
        func_080D30CC(child3, 3, FIELD_AT(*child3, i32 *, 8));
    }
    child4 = FIELD_AT(self, void ***, 0x538);
    if (child4 != NULL) {
        func_080D30CC(child4, 3, FIELD_AT(*child4, i32 *, 8));
    }
    child5 = FIELD_AT(self, void ***, 0x534);
    if (child5 != NULL) {
        func_080D30CC(child5, 3, FIELD_AT(*child5, i32 *, 8));
    }
    child6 = FIELD_AT(self, void ***, 0x530);
    if (child6 != NULL) {
        func_080D30CC(child6, 3, FIELD_AT(*child6, i32 *, 8));
    }
    child7 = FIELD_AT(self, void ***, 0x52C);
    if (child7 != NULL) {
        func_080D30CC(child7, 3, FIELD_AT(*child7, i32 *, 8));
    }
    child8 = FIELD_AT(self, void ***, 0x528);
    if (child8 != NULL) {
        func_080D30CC(child8, 3, FIELD_AT(*child8, i32 *, 8));
    }
    child9 = FIELD_AT(self, void ***, 0x524);
    if (child9 != NULL) {
        func_080D30CC(child9, 3, FIELD_AT(*child9, i32 *, 8));
    }
    child10 = FIELD_AT(self, void ***, 0x520);
    if (child10 != NULL) {
        func_080D30CC(child10, 3, FIELD_AT(*child10, i32 *, 8));
    }
    dialog = FIELD_AT(self, i32 *, 0x51C);
    if (dialog != 0) {
        func_08050A98(dialog, 3);
    }
    SceneContext_Destroy(self, flags);
}
