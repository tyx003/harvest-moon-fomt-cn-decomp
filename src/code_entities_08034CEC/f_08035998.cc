#include "prelude.h"

// CN 0x08035998（180 字节）
//
// 一个「换装/换姿势」的批处理，最后把两个动画号分别交给
// 0x0803569C（+0x44）和 0x080356D4（+0x46）。
//
// 结构：
//   a = 0x22F, b = 0x233（= a + 4）为默认值；
//   若 NPC 状态是 3 且 +0x04 == 0x1D：
//     * 谓词 0x08035874 成立，或 +0x216B 那个 u8 的 bit5..6 == 1 → a = 0x23F；
//     * 否则若「0x0809FDBC、时间 <= 59、0x080349F8 认这个坐标」全成立
//       → a = 0x247, b = 0x24B（= a + 4）。
//
// 逐字节要点：
//   * 先算两个默认常量再取 self->unk_34（ROM 里 ldr r7/ldr r0 在 ldr r5,[r4,#52] 之前）。
//   * 默认值/新值都是成对出现且差 4，写成 `0x22F + 4` 才会生成 `adds r0,#4`
//     复用同一个池字面量（写成两个独立字面量会多 4 字节）。
//   * 取 bit5..6 必须写 `((u32)x << 25) >> 30`（lsls/lsrs）；
//     写成 `(x >> 5) & 3` 是 lsrs/ands，字节不同。
//   * 0x0809FDBC 返回的不是 bool（ROM 里没有 lsls 归一化），声明成 u32；
//     0x080D30C8 同理要声明成 u32，否则转成指针时会多一条 lsrs。

struct Unk_08035998_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_08035998_Obj
{
    /* +00 */ Unk_08035998_Vt * vt;
};

struct Unk_08035998
{
    /* +00 */ Unk_08035998_Obj * unk_00;
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x34);
    /* +34 */ u8 * unk_34;
};

EC u32 func_0809FEC8(void * p);
EC bool func_08035874(void * self);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809E510(void);
EC bool func_080349F8(void * p, void * q);
EC u32 func_080D30C8(void * obj, void * fn);
EC void func_0803569C(void * self, u32 value);
EC void func_080356D4(void * self, u32 value);

EC void func_08035998(Unk_08035998 * self)
{
    u32 a = 0x22F;
    u32 b = 0x22F + 4;
    u8 * p = self->unk_34;

    if (func_0809FEC8(p + 0x1CD4) == 3 && self->unk_04 == 0x1D)
    {
        if (func_08035874(self) || (((u32)p[0x216B] << 25) >> 30) == 1)
        {
            a = 0x23F;
        }
        else if (func_0809FDBC(p + 0x1CD4) && func_0809E510() <= 59
                 && func_080349F8(p, (u8 *)func_080D30C8(self->unk_00,
                                                         self->unk_00->vt->unk_144) + 10))
        {
            a = 0x247;
            b = 0x247 + 4;
        }
    }

    func_0803569C(self, a);
    func_080356D4(self, b);
}