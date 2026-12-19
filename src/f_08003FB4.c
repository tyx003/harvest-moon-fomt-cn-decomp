// 0x08003FB4 —— 名牌登记尝试（cn_fill_011 第 9 函数），中文版
// 来源：美版 src/sub_08003FB0.c（美版 0x08003FB0，260B 同长）
// 映射：sub_080003F0->func_080003DC, sub_080003FC->func_080003E8,
//   sub_08000484->func_08000470, sub_08000508->func_080004F4,
//   sub_0800053C->func_08000528, sub_0800379C->func_080037A8,
//   MusicPlaySongById->func_08008B74, sub_080115C4->func_08011590,
//   sub_08050DDC->func_08050B54, (void*)0x080E8914->0x080E7CFC
#include "prelude.h"
#undef EC
#define EC

EC i32 func_080003DC(u8 *, u8);
EC void func_080003E8(u8 *, u8);
EC void func_08000470(u8 *, u8);
EC void func_080004F4(u16);
EC u16 func_08000528(i32);
EC void func_080037A8(void *, void *, i32);
EC void func_08008B74(void *, i32);
EC i32 func_08011590(void *, i32, i32);
EC void func_08050B54(void *, void *, i32, i32);

EC i32 func_08003FB4(u8 *arg0)
{
    u16 flag[2];
    i32 ret;
    u16 *flagp;
    u8 *p8c;
    u8 *p10;
    u8 *p18;
    u8 b85;
    i32 count;
    u8 *p90;
    u8 *base;
    u8 *tmp;
    i16 off;
    i32 mask;
    if ((*(i32 *)(arg0 + 8)) != 0) {
        b85 = arg0[0x85];
        tmp = arg0 + 0x90;
        ret = func_080003DC(tmp, b85);
        count = 3;
        p90 = tmp;
        p10 = arg0 + 0x10;
        p8c = arg0 + 0x8C;
        p18 = p10 + 8;
        flagp = flag;
        off = b85 << 7;
        base = (u8 *)(((u32)off) + ((u32)arg0));
        base += 0x98;
        mask = 0x1000;
        do {
            *flagp = func_08000528(mask) & mask;
            if (func_08011590(*(void **)(arg0 + 8), (i32)p90, ret) == 0) {
                func_080037A8(arg0, arg0 + (off + 0x98), *(i32 *)(arg0 + 8));
                func_08050B54(p10, base, 0, 0);
                *(i32 *)p8c = 3;
                func_08008B74(p18, 0xC5);
                func_080003E8(p90, b85);
                func_08000470(p90, b85);
                { u16 *g = flag; mask = *g != 0; if (mask) func_080004F4(*g); }
                return 1;
            }
            { u16 *g = flag; if (*g) func_080004F4(*g); }
            count--;
        } while (count != 0);
    }
    func_08050B54(arg0 + 0x10, (void *)0x080E7CFC, 0, 0);
    *(i32 *)(arg0 + 0x8C) = 3;
    func_08008B74(arg0 + 0x18, 0xC7);
    return 0;
}
