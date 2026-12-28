#define ChickenActorPose_LookupAnimationForPose func_08022714
#define ChickenActorPose_ApplyPoseState func_08022648
#include "prelude.h"
i32 func_08022738(void *, i32);
#undef EC
u16 ChickenActorPose_LookupAnimationForPose(void *object, i32 index);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809B6E4(i32);
void *func_080D30C8(void *object, void *arg2);
void func_08031F44(void *object, i32 arg);
void func_08031F2C(void *object, i32 arg);
void func_0801FE14(void *object, i32 arg);
void func_08032118(void *object, i32 arg, i32 arg2);
void func_0803215C(void *object);

void ChickenActorPose_ApplyPoseState(void *arg0, i32 arg1, i32 arg2) {
    i32 n;
    i32 var_r6;
    i32 var_r1;
    u32 v8;
    void **temp_r0;
    void **temp_r1;

    n = ((i32 (*)(void *, i32))ChickenActorPose_LookupAnimationForPose)(arg0, arg1);
    if (*(u16 *)((u8 *)arg0 + 0x22) != n) func_08031F44(arg0, n);
    if (*((u8 *)arg0 + 0x20) != arg2) func_08031F2C(arg0, arg2);
    func_0801FE14(arg0, func_08022738(arg0, arg1));
    if (arg1 != *((u8 *)arg0 + 0x38)) {
        var_r6 = -1;
        var_r1 = func_0809B6E4(*(i32 *)((u8 *)arg0 + 0x34)) ? 3 : 0;
        if (arg1 == var_r1) {
            temp_r0 = *(void **)arg0;
            temp_r1 = *(void **)(*(u32 *)temp_r0 + 0x144);
            v8 = *(u8 *)((u8 *)func_080D30C8(temp_r0, temp_r1) + 0xA);
            v8 = (v8 << 27) >> 27;
            if (v8 - 6 > 14) var_r6 = 8;
        }
        if (var_r6 >= 0) func_08032118(arg0, var_r6, 1);
        else func_0803215C(arg0);
    }
    *((u8 *)arg0 + 0x38) = arg1;
}
