#define HarvestSpriteActor_ComputeTaskMoveSpeed func_080336A8
#define HarvestSpriteActor_Construct func_080336BC
#define HarvestSpriteActor_ApplyMotionMode func_08033F14
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080F14E8[];
extern u16 D_080F152E[];
extern u32 D_080E5D08[];

void *func_0809FDF0(u8 *p, i32 a, i32 b);
void func_08031E70(void *obj, i32 a, void *rec, i32 kind, i32 value);
void *func_080A03D4(void *p, i32 idx);
void *func_0809E23C(void *rec, u32 idx);
void sub_08032130(void *p, i32 *rec);
i32 func_0809E094(void *p);
i32 func_0809E0A4(void *p, i32 v);
i32 HarvestSpriteActor_ComputeTaskMoveSpeed(i32 x);
void HarvestSpriteActor_ApplyMotionMode(u8 *obj, i32 arg1, i32 arg2, i32 arg3);

void *HarvestSpriteActor_Construct(void *obj, i32 a1, i32 a2, i32 a3, i32 a4)
{
    i32 buf[2];
    i32 rec[2];
    u32 v;
    u32 flag;
    u32 f34;
    u32 nv;
    u8 *p8;

    func_0809FDF0((u8 *)buf, a3, D_080F14E8[a2]);
    func_08031E70(obj, a1, buf, 2, D_080F152E[a2]);
    *(u32 *)((u8 *)obj + 0x14) = (u32)D_080E5D08;
    *(u8 *)((u8 *)obj + 0x30) = (v = 0, a2);
    *(u32 *)((u8 *)obj + 0x34) = (u32)func_080A03D4((void *)a3, a2);
    *(u32 *)((u8 *)obj + 0x38) = a3 + 0x438;
    *(u32 *)((u8 *)obj + 0x3C) = a4;
    *(u8 *)((u8 *)obj + 0x41) = v;
    *(u8 *)((u8 *)obj + 0x42) = v;
    flag = 0x8000;
    switch (*(u32 *)(*(u32 *)((u8 *)obj + 0x34) + 0x1C)) {
    case 4:
        v = 4;
        break;
    case 2:
        v = *(u8 *)(*(u32 *)((u8 *)obj + 0x34) + 0x22);
        break;
    case 0:
        func_0809E23C(rec, a2);
        sub_08032130(obj, rec);
        break;
    case 3:
        v = 1;
        f34 = *(u32 *)((u8 *)obj + 0x34);
        flag = HarvestSpriteActor_ComputeTaskMoveSpeed(func_0809E0A4((void *)f34, func_0809E094((void *)f34)));
        break;
    case 1:
    case 5:
        v = 1;
        break;
    }
    nv = ~v;
    p8 = (u8 *)obj + 0x40;
    *p8 = nv;
    HarvestSpriteActor_ApplyMotionMode(obj, v, *(p8 - 0x20), flag);
    return obj;
}
