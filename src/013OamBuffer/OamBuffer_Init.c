/* HMcn semantic names: generated ABI aliases */
#define TaskListGuard_Append func_080095C8
#define OamBuffer_Init func_0800974C
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08000528(i32);
extern void func_080004F4(void);
extern void IntrusiveTaskList_Append(i32, i32);

static inline u32 maskInterrupts(u16 mask) {
    return mask & func_08000528(mask);
}

void TaskListGuard_Append(i32 a, i32 b);

typedef struct {
    u8 a0, a1, a2, a3;
    u8 recs[128][8];
} HitList;

void *OamBuffer_Init(HitList *t, u8 arg1, u8 arg2) {
    u8 *cur;
    u8 *end;
    t->a1 = arg1 & 0x7F;
    t->a0 = arg1 & 0x7F;
    t->a3 = arg2 & 0x1F;
    t->a2 = arg2 & 0x1F;
    cur = (u8 *)t + 4;
    end = (u8 *)t + 0x404;
    do {
        cur[1] = 2;
        cur += 8;
    } while (cur != end);
    return t;
}

typedef struct {
    void *self;
    i16 hp;
    i32 value;
    u8 flag;
    u16 timer;
} Attr;

void StopSoundEffect(Attr *a, i16 arg1, i32 arg2, i32 arg3);

void StartSoundEffect(Attr *a, i16 arg1, i32 arg2, i32 arg3);
