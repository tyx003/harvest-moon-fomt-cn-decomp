/* HMcn semantic names: generated ABI aliases */
#define EntryName_ValidateName func_08006C0C
// 0x08006C0C —— 名牌登记名称校验（cn_fill_011 第 44 函数），中文版
// 来源：美版 src/sub_08006C74.c（US 0x08006C74，124B；CN 164B +40）
// CN 差异（按 ROM 反汇编逐指令重建，代码形状与美版不同）：
//   1. 名牌字符为双字节：校验循环步进 2（i=0,2,..,10），循环内 u16 局部量
//      ch = name[i]<<8 | name[i+1]；ch==0x8151（全角'？'）或 ==0x8140
//      （全角空白）计入 count；count==6（全 6 对均占位）判无效（len=0）；
//   2. 改写阶段把 name 缓冲内长度前的 0x8151 对改为 0x81,0x40（全角空白）；
//   3. 偏移 -0xC0：src 0x461C→0x455C、name 0x4629→0x4569，字段顺序同美版；
//      开头 func_080D32E0(name, src) 为 strcpy（BL 0x080D32E0，从 ROM 反汇
//      编确认）：把 0x455C 原始输入复制到 0x4569 工作缓冲 name，后续读改写
//      均作用于 name（0x4569）；
//   4. US 版循环单字节步进 1（'_'→' '，0x5F→0x20），CN 为全角对替换；
//   5. agbcc 形态要点：半字值必须经循环内 u16 局部量承接（直接把
//      (a<<8)|b 写进 if 条件会得到 cmp r1 用的另一组寄存器分配，差 8 字节）。
#include "prelude.h"
#undef EC
#define EC

extern void * func_080D32E0(void *, void *);

struct NameSt { u8 pad[0x455C]; u8 src[0xD]; u8 name[13]; };

EC u32 EntryName_ValidateName(struct NameSt *arg0)
{
    i32 len = 0;
    i32 count = 0;
    i32 i;
    i32 j;
    func_080D32E0(arg0->name, arg0->src);
    for (i = 0; i <= 11; i += 2) {
        u16 ch = (arg0->name[i] << 8) | arg0->name[i + 1];
        if (ch == 0x8151)
            count++;
        else {
            if (ch == 0x8140)
                count++;
            len = i + 2;
        }
    }
    if (count == 6)
        len = 0;
    else {
        for (j = 0; j < len; j += 2) {
            u16 ch = (arg0->name[j] << 8) | arg0->name[j + 1];
            if (ch == 0x8151) {
                arg0->name[j] = 0x81;
                arg0->name[j + 1] = 0x40;
            }
        }
    }
    arg0->name[len] = 0;
    return (u32)(-len | len) >> 31;
}
