// 0x08003F04 —— 状态标签选择（cn_fill_011 第 8 函数），中文版
// 来源：美版 src/sub_08003F00.c（美版 0x08003F00，176B 同长）
// 数据映射（case 分支逐一核对）：
//   D_080E87BC->gUnk_080E7BA0  D_080E87C8->gUnk_080E7BAC
//   D_080E87D8->gUnk_080E7BBC  D_080E87F0->gUnk_080E7BD8
//   D_080E8848->gUnk_080E7C28  D_080E8874->gUnk_080E7C5C
//   D_080E870C->gUnk_080E7AE0  D_080E88C4->gUnk_080E7CAC
//   sub_08050DDC->func_08050B54
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_080E7BA0[], gUnk_080E7BAC[], gUnk_080E7BBC[], gUnk_080E7BD8[],
          gUnk_080E7C28[], gUnk_080E7C5C[], gUnk_080E7AE0[], gUnk_080E7CAC[];
EC void func_08050B54(void *, void *, i32, i32);

EC void func_08003F04(u8 *object)
{
    void *label = 0;

    switch (*(u32 *)(object + 0x80)) {
    case 0: {
        i32 byte = *(u8 *)(object + 0x84);
        label = gUnk_080E7BAC;
        if (byte != 0)
            label = gUnk_080E7BA0;
        break;
    }
    case 1: {
        u8 *p = (u8 *)((*(u8 *)(object + 0x85) << 7) + (u32)object);
        i32 flag;

        p += 0x98;
        flag = 0;
        if (*p == 0)
            flag = 1;
        if (flag == 0)
            label = (u8 *)((*(u8 *)(object + 0x85) << 7) + (u32)object + 0x98);
        else
            label = gUnk_080E7BBC;
        break;
    }
    case 2:
        label = gUnk_080E7BD8;
        break;
    case 3:
        label = gUnk_080E7C28;
        break;
    case 4:
        label = gUnk_080E7C5C;
        break;
    case 5:
        label = gUnk_080E7CAC;
        break;
    }
    func_08050B54(object + 0x10, label ? label : gUnk_080E7AE0, 0, 0);
}
