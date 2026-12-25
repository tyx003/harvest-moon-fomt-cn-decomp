/* HMcn semantic names: generated ABI aliases */
#define EntryName_DeleteCharacter func_08006BBC
#include "prelude.h"
#undef EC
#define EC

// 0x08006BBC —— 名牌登记场景：删除光标处字符（后续字符左移一格，末尾补空白对 0x8151）。
// 被已接线的 f_08006CB0 以 func_08006BBC(u8* screen, u8 index) 调用。
// 与美版 sub_08006C3C（单字节字符、'_' 结尾）语义同源但字符为双字节：
//   索引先 ×2，搬运以 2 字节为单位，末尾写全角空白对 0x81 0x51。
// 场景偏移规律 -0xC0：0x461C→0x455C（名称缓冲），0x4627→0x4566/0x4567（末尾空白对）。
// 匹配形状（Cyphco levers B226/B245/B010）：拷贝指针按赋值点拆成 d1/d2 两个
// 块局部，首个赋值（d1）需 depth-3 do-while 包裹提升伪寄存器优先级；
// 第二拷贝源下标须为独立语句 k = i + 3（不可合并进 arr[j+1] 或 j 自增），
// 否则源地址临时寄存器轮换错位。

EC void EntryName_DeleteCharacter(u8 * base, u8 index)
{
    u8 *arr;
    u8 i;
    u32 j;
    u8 *d1;
    u8 *d2;
    u32 k;

    i = index * 2;
    if (i <= 9)
    {
        arr = base + 0x455C;
        do
        {
            do { do { do { d1 = &arr[i]; } while (0); } while (0); } while (0);
            j = i + 2;
            *d1 = arr[j];
            d2 = &arr[i + 1];
            k = i + 3;
            *d2 = arr[k];
            i = j;
        } while (i <= 9);
    }

    base[0x4566] = 0x81;
    base[0x4567] = 0x51;
}
