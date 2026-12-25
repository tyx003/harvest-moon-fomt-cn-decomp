/* HMcn semantic names: generated ABI aliases */
#define InputManager_UpdateNewKeys func_08009198
#define InputManager_UpdateRepeatKeys func_08009270
#define TaskListGuard_Append func_080095C8
#define IntrusiveTaskList_NodeDestroy func_080098B4
#define IntrusiveTaskList_Update func_08009910
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08000528(i32);
extern void func_080004F4(u16);
extern void IntrusiveTaskList_Append(i32, i32);

static inline u32 maskInterrupts(u16 mask) {
    return mask & func_08000528(mask);
}

void TaskListGuard_Append(i32 a, i32 b);

extern u32 D_080E5C34[];
extern void func_08000608(void *);

typedef struct {
    void *first;
    void *second;
    u32 vtable;
} Unk98C0;

void IntrusiveTaskList_NodeDestroy(Unk98C0 *p, i32 flags);

typedef struct Node991C {
    u32 pad;
    struct Node991C *next;
    void **vtbl;
} Node991C;

typedef struct {
    u32 pad0, pad4;
    void *mgr;
    Node991C *head;
} List991C;

extern i32 func_080D30C8(void *, void *);
extern void func_080D30CC(void *, void *, void *);

i32 IntrusiveTaskList_Update(List991C *self) {
    Node991C *cur = self->head;
    Node991C *end = (Node991C *)((u8 *)self + 0x10);
    Node991C *node;
    while (cur != end) {
        node = cur;
        cur = cur->next;
        if ((i8)func_080D30C8(node, node->vtbl[2]) == 0)
            func_080D30CC(self, node, *(void **)((u8 *)self->mgr + 0x14));
    }
    return 1;
}

extern u32 InputManager_UpdateNewKeys(void *);

typedef struct {
    u16 mask;
    u16 pad[3];
    u16 result;
    u16 val10;
    u16 val0C;
    u16 pad2;
    i16 slots[10];
} Obj927C;

u32 InputManager_UpdateRepeatKeys(Obj927C *obj);
