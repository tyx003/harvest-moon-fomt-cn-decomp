/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_ExecuteDescriptors func_08008FEC
#define InputManager_InitFromValue func_08009184
#define InputManager_ConstructWithConfig func_0800922C
#define TaskListGuard_Append func_080095C8
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0674(i32 *, i32, i32, i32);
void *InputManager_InitFromValue(void *, i32);

void DmaTransfer_ExecuteDescriptors(u8 *arg0, u8 *arg1) {
    i32 *sp0;
    u32 dma = (u32)&REG_DMA3SAD;
    u8 *var_r4 = arg0;
    if (var_r4 != arg1) {
        do {
            i32 *var_r3 = *(i32 **)(var_r4 + 4);
            if (*(i32 *)var_r4 == 1) {
                sp0 = var_r3;
                var_r3 = (void *)&sp0;
            }
            func_080D0674(var_r3, *(i32 *)(var_r4 + 8), *(i32 *)(var_r4 + 0xC), dma);
            var_r4 += 0x10;
        } while (var_r4 != arg1);
    }
}

typedef struct { u8 pad[16]; u16 count:10, rest:6; } Cnt9;

void sub_08009B7C(Cnt9 *p, i32 n);

void *InputManager_ConstructWithConfig(void *arg0, u16 arg1, u16 arg2, i32 arg3);

extern u16 func_08000528(i32);
extern u16 func_080004F4(i32);
extern void IntrusiveTaskList_Append(i32, i32);

static inline u32 maskInterrupts(u16 mask) {
    return mask & func_08000528(mask);
}

void TaskListGuard_Append(i32 a, i32 b);
