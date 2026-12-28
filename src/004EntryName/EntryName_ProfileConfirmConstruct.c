/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmConstruct func_08004F14
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_Construct func_0800844C
#define SoundManager_GetPlayerForSong func_08008D44
// 0x08004F14 —— 档案文本格式化（cn_fill_011 第 32 函数），中文版
// 来源：美版 src/sub_08004F10_format_text.c（美版 0x08004F10，460B；CN 548B +88）
// CN 差异：日期拼接前后各多一次常量串 Append16（gUnk_080E7DB8 / gUnk_080E7DC0）；
//   计数死循环合二为一（x=7 do-- while(!=-1)，US 为两个 x=3）；偏移 -0x200；
//   vtable 0x080E5AE4->0x080E4ED8；sub_0800E2F8->func_0800E2C4
#include "prelude.h"
#undef EC
#define EC

typedef struct
{
    u32 season : 2;
    u32 day : 5;
    u32 rest : 25;
} PackedDate;
inline static u32 Day(u32 v)
{
    return ((PackedDate *)(&v))->day;
}
inline static u32 Season(u32 v)
{
    return ((PackedDate *)(&v))->season;
}

EC void * __builtin_new(u32);
EC void *SceneContext_Construct(void *);
EC void TilePaletteManager_PaletteHandleSet_Init(void *);
EC void TilePaletteManager_PaletteHandleSet_Destroy(void *, i32);
EC void TilePaletteManager_TileHandleSet_Init(void *);
EC void TilePaletteManager_TileHandleSet_Destroy(void *, i32);
EC i32 SoundManager_GetPlayerForSong(i32);
EC void *func_08050A4C(void *, i32, i32, i32, i32, void *, void *);
EC i32 func_080D3330(void *);
EC void func_080D314C(void *, void *, i32);
EC void func_0804E98C(i32, u8 *, i32);
EC void *GameDate_GetSeasonName(i32);
extern u8 gUnk_080E7DB8[];
extern u8 gUnk_080E7DC0[];
inline static void InitByte(u8 *p, u32 value)
{
    *p = value;
}

inline static void Append16(u8 *d, u8 *s)
{
    u32 length;
    u32 n;
    u32 capacity;
    u8 *end;
    length = func_080D3330(d);
    end = d + length;
    capacity = 15 - length;
    if (capacity)
    {
        n = func_080D3330(s);
        if (n > capacity)
            n = capacity;
        func_080D314C(end, s, n);
        end[n] = 0;
    }
}


EC void *EntryName_ProfileConfirmConstruct(void *arg0, u8 *arg1, u32 arg2, u8 *arg3, u8 *arg4)
{
    typedef struct
    {
        u8 bytes[3];
        u8 last;
    } __attribute__((aligned(4))) LocalHandle;
    LocalHandle localA;
    LocalHandle localB;
    u8 text[16];
    u8 *sp24;
    void *temp_r4;
    i32 var_r0;
    i8 *var_r0_3;
    u32 temp_r0;
    u32 temp_r5_2;
    u32 var_r4;
    u8 *temp_r5;
    u8 *temp_r5_4;
    u8 *temp_r5_5;
    u8 *temp_r6;
    u8 *temp_r9;

    sp24 = arg3;
    SceneContext_Construct(arg0);
    *((i32 *)(((u8 *)arg0) + 4)) = 0x080E4ED8;
    var_r0 = 7;
    do
    {
        var_r0 -= 1;
    } while (var_r0 != (-1));
    *((i32 *)(((u8 *)arg0) + 0x1828)) = 2;
    temp_r4 = __builtin_new(4);
    TilePaletteManager_TileHandleSet_Init(&localA);
    TilePaletteManager_PaletteHandleSet_Init(&localB);
    *((void **)(((u8 *)arg0) + 0x182C)) = func_08050A4C(temp_r4, 0, 0x1C, 4, 0, &localA, &localB);
    TilePaletteManager_PaletteHandleSet_Destroy(&localB, 2);
    TilePaletteManager_TileHandleSet_Destroy(&localA, 2);
    temp_r4 = ((u8 *)arg0) + 0x1830;
    *((i32 *)temp_r4) = SoundManager_GetPlayerForSong(0xC8);
    var_r0_3 = ((i8 *)arg0) + 0x1834;
    {
        i32 i = 3;
        do
        {
            *var_r0_3 = 0;
            var_r0_3 += 0x10;
            i -= 1;
        } while (i != (-1));
    }
    InitByte(((u8 *)arg0) + 0x1876, 0);
    temp_r5 = ((u8 *)arg0) + 0x1834;
    var_r4 = func_080D3330(arg1);
    if (var_r4 > 0xFU)
    {
        var_r4 = 0xF;
    }
    func_080D314C(temp_r5, arg1, var_r4);
    temp_r5[var_r4] = 0;
    func_0804E98C(Day(arg2) + 1, text, 2);
    temp_r9 = GameDate_GetSeasonName(Season(arg2));
    temp_r6 = ((u8 *)arg0) + 0x1844;
    {
        u32 temp_r0;
        u8 *temp_r1;
        u32 temp_r5_2;
        u32 var_r4_2;
        var_r4_2 = (u32)temp_r9;
        temp_r0 = func_080D3330(temp_r6);
        temp_r1 = &temp_r6[temp_r0];
        temp_r5_2 = 0xF - temp_r0;
        if (temp_r5_2 != 0)
        {
            var_r4_2 = func_080D3330((u8 *)var_r4_2);
            do { if (var_r4_2 > temp_r5_2) { var_r4_2 = temp_r5_2; } } while (0);
            func_080D314C(temp_r1, temp_r9, var_r4_2);
            temp_r1[var_r4_2] = 0;
        }
    }
    Append16(temp_r6, gUnk_080E7DB8);
    Append16(temp_r6, text);
    Append16(temp_r6, gUnk_080E7DC0);
    temp_r5_4 = ((u8 *)arg0) + 0x1854;
    var_r4 = func_080D3330(sp24);
    if (var_r4 > 0xFU)
    {
        var_r4 = 0xF;
    }
    func_080D314C(temp_r5_4, sp24, var_r4);
    temp_r5_4[var_r4] = 0;
    temp_r5_5 = ((u8 *)arg0) + 0x1864;
    var_r4 = func_080D3330(arg4);
    if (var_r4 > 0xFU)
    {
        var_r4 = 0xF;
    }
    func_080D314C(temp_r5_5, arg4, var_r4);
    temp_r5_5[var_r4] = 0;
    return arg0;
}
