/* HMcn semantic names: generated ABI aliases */
#define SceneContext_AuxiliaryContainerDestroy func_08008A70
#define SoundManager_Unresolved_08008D98 func_08008D98
#define TaskListGuard_Destroy func_080095A4
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
void TaskListGuard_Destroy(void *, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E5B58[];
extern u32 D_080E5B64[];
void SoundManager_Unresolved_08008D98(void);
void func_08000608(void *);
void IntrusiveTaskList_NodeDestroy(void *, i32);
void func_080D70FC(void *, i32);

void SceneContext_AuxiliaryContainerDestroy(void **arg0, i32 arg1) {
    void *r5;
    void *r4;
    r5 = *arg0;
    if (r5 != NULL) {
        if (*(u8 *)((u8 *)r5 + 0x68) != 0) {
            SoundManager_Unresolved_08008D98();
        }
        r4 = (u8 *)r5 + 0x34;
        *(u32 *)((u8 *)r4 + 0x30) = (u32)(u8*)0x080E4F4C;
        *(u32 *)((u8 *)r4 + 0x08) = (u32)D_080E5B64;
        func_080D70FC((u8 *)r5 + 0x50, 0);
        TaskListGuard_Destroy(r4, 2);
        IntrusiveTaskList_NodeDestroy((u8 *)r5 + 0x28, 2);
        TaskListGuard_Destroy((u8 *)r5 + 0x0C, 2);
        IntrusiveTaskList_NodeDestroy(r5, 2);
        func_08000608(r5);
    }
    if (arg1 & 1) {
        func_08000608(arg0);
    }
}
