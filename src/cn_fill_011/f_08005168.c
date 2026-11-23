// 0x08005168 —— 名牌场景关闭序列（cn_fill_011 第 22 函数），中文版
// 来源：美版 src/sub_0800510C.c（美版 0x0800510C，348B 同长）
// 映射：sub_08005268->func_080052C4, sub_08005274->func_080052D0,
//   sub_0800528C->func_080052E8, sub_08005814->func_080056D4,
//   UpdateSceneFrame->func_080087D0, InputUpdateKeys->func_080088C0,
//   GetKeyFlags->func_080088DC, GetDisplayRegs->func_08008920,
//   GetSceneTaskQueue->func_08008948, sub_08009314->func_08009308,
//   StartSoundEffect->func_08009354, StopSoundEffect->func_08009380,
//   sub_080D3960 跳板→虚表槽间接调用（_call_via_r2 形），
//   vtable 0x080E5BCC->0x080E4FC0，scene+0x1A74->0x1874
#include "prelude.h"
#undef EC
#define EC

typedef struct { i32 a; i32 b; void *vt; } Rec;
typedef struct { void *value; void **from; i32 z; } Tr;
EC void * __builtin_new(u32);
EC void func_080052C4(void *);
EC void func_080052D0(void *);
EC void func_080052E8(void *);
EC void func_080056D4(void *);
EC void func_080087D0(void *);
EC void func_080088C0(void *);
EC i32 func_080088DC(void *);
EC void * func_08008920(void *);
EC void * func_08008948(void *);
EC void func_08009308(void *, void *);
EC void func_08009354(void *, i32, i32, i32);
EC void func_08009380(void *, i32, i32, i32);

EC void * func_08005168(void **ret, u8 *scene)
{
    volatile i16 shadowValue;
    void *volatile soundTask;
    void *regs;
    void *regs2;
    void *taskQueue;
    void *taskQueue2;
    void **queueVt;
    void **valueSlot;
    void **queueVt2;
    Rec *task;
    i32 state;
    i32 done;
    Tr transfer;
    i32 *fromSlot;
    i32 taskWord;
    void *q;
    func_080052C4(scene);
    func_080052D0(scene);
    func_080052E8(scene);
    regs = func_08008920(scene);
    shadowValue = 63;
    *((i16 *)(((u8 *)regs) + 0x50)) = 63;
    task = __builtin_new(0x10);
    regs2 = func_08008920(scene);
    task->a = 0;
    task->b = 0;
    task->vt = (void *)0x080E4FC0;
    func_08009308(((u8 *)task) + 0xC, regs2);
    soundTask = task;
    func_08009354(((u8 *)task) + 0xC, 0x889, 1, 1);
    taskQueue = func_08008948(scene);
    queueVt = *((void ***)(((u8 *)taskQueue) + 8));
    ((void (*)(void *, void *))queueVt[4])(taskQueue, soundTask);
    state = 0;
    done = 0;
    valueSlot = &transfer.value;
    fromSlot = (i32 *)&transfer.from;
    do {
        func_080087D0(scene);
        func_080088C0(scene);
        func_080088DC(scene);
        switch ((i32)(i16)state) {
        case 0:
            taskWord = *((i32 *)soundTask);
            if (((-taskWord) | taskWord) >= 0)
                state = 1;
            break;
        case 1:
            func_080056D4(scene);
            if (*((u8 *)(scene + 0x1874)) != 0)
                state = 2;
            break;
        case 2:
            func_08009380(((u8 *)soundTask) + 0xC, 0x889, 1, 1);
            taskQueue2 = func_08008948(scene);
            queueVt2 = *((void ***)(((u8 *)taskQueue2) + 8));
            ((void (*)(void *, void *))queueVt2[4])(taskQueue2, soundTask);
            state = 3;
            break;
        case 3:
            taskWord = *((i32 *)soundTask);
            if (((-taskWord) | taskWord) >= 0)
                done = 1;
            break;
        }
    } while (done == 0);
    transfer.value = 0;
    *((void ***)&transfer.from) = valueSlot;
    fromSlot[1] = 0;
    *valueSlot = 0;
    *ret = 0;
    q = transfer.value;
    if (q != 0)
        ((void (*)(void *, u32))((void **)*(void **)q)[2])(q, 3);
    q = soundTask;
    if (q != 0)
        ((void (*)(void *, u32))((void **)*(void **)(((u8 *)q) + 8))[3])(q, 3);
    return ret;
}
