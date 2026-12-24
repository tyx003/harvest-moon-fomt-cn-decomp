/* HMcn semantic names: generated ABI aliases */
#define EntryName_NameEntryCursor_Move func_080068D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
// 0x080068D4 —— 名牌登记光标移动（cn_fill_011 第 45 函数），中文版
// 来源：美版 src/NameEntryCursor_Move.c（US 0x08006954，412B；CN 492B +80）
// CN 差异（按 ROM 精读重建）：列宽上限随语言字动态取 9/12
//   （lang=*(s32*)(p+0x4540)，==2 则 12 否则 9，US 固定 12）；行 6 的左右
//   重锚定改为三路映射（右：≤4→7,5-9→12,>9→2；左：≤4→12,5-9→2,>9→7）；
//   上滚越界只置行=6（不锚列）；下滚无行 6 锚列；其余同美版（含
//   up/down 零值本地当常量用的寄存器分配痕迹）。偏移 -0xC0。
//   三路映射写法对 agbcc 代码生成敏感：右分支须为外层 col>4 嵌套内层
//   if(col>9)col=2 else col=12，左分支内层须为 if(col>9)col=7 else col=2，
//   才能得到 ROM 的 ble/bgt 入口方向与尾部合并块排布。
#include "prelude.h"
#undef EC
#define EC

EC u32 SceneContext_InputGetRepeatKeys(void);
EC void SoundManager_PlaySongById(void *, i32);

static inline u8 MaskKeys(u32 keys, u32 mask) { return keys & mask; }
static inline i32 ColLimit(u8 *p)
{
    i32 lang = *(i32 *)(p + 0x4540);
    i32 limit = 9;
    if (lang == 2)
        limit = 12;
    return limit;
}

EC void EntryName_NameEntryCursor_Move(u8 *p)
{
    u32 keys;
    u8 up, down;
    i32 limit;

    keys = SceneContext_InputGetRepeatKeys();
    up = MaskKeys(keys, 64);
    if (up)
    {
        SoundManager_PlaySongById((void **)(p + 0x4534), 203);
        --*(i8 *)(p + 0x4545);
        if (*(i8 *)(p + 0x4545) < 0)
            p[0x4545] = 6;
        if (*(i8 *)(p + 0x4545) == 5)
        {
            limit = ColLimit(p);
            if (*(i8 *)(p + 0x4544) > limit)
                --p[0x4545];
        }
    }
    else
    {
        down = MaskKeys(keys, 128);
        if (down)
        {
            SoundManager_PlaySongById((void **)(p + 0x4534), 203);
            ++*(i8 *)(p + 0x4545);
            if (*(i8 *)(p + 0x4545) > 6)
                p[0x4545] = up;
            if (*(i8 *)(p + 0x4545) == 5)
            {
                limit = ColLimit(p);
                if (*(i8 *)(p + 0x4544) > limit)
                    ++p[0x4545];
            }
        }
        else if (keys & 16)
        {
            SoundManager_PlaySongById((void **)(p + 0x4534), 203);
            if (*(i8 *)(p + 0x4545) == 6)
            {
                if (*(i8 *)(p + 0x4544) > 4)
                {
                    if (*(i8 *)(p + 0x4544) > 9)
                        p[0x4544] = 2;
                    else
                        p[0x4544] = 12;
                }
                else
                    p[0x4544] = 7;
            }
            else
            {
                ++*(i8 *)(p + 0x4544);
                if (*(i8 *)(p + 0x4545) == 5)
                {
                    limit = ColLimit(p);
                    if (*(i8 *)(p + 0x4544) > limit)
                        p[0x4544] = down;
                }
                else if (*(i8 *)(p + 0x4544) > 14)
                    p[0x4544] = down;
            }
        }
        else if (keys & 32)
        {
            SoundManager_PlaySongById((void **)(p + 0x4534), 203);
            if (*(i8 *)(p + 0x4545) == 6)
            {
                if (*(i8 *)(p + 0x4544) <= 4)
                    p[0x4544] = 12;
                else if (*(i8 *)(p + 0x4544) > 9)
                    p[0x4544] = 7;
                else
                    p[0x4544] = 2;
            }
            else
            {
                --*(i8 *)(p + 0x4544);
                if (*(i8 *)(p + 0x4545) == 5)
                {
                    limit = ColLimit(p);
                    if (*(i8 *)(p + 0x4544) < 0)
                        p[0x4544] = limit;
                }
                else if (*(i8 *)(p + 0x4544) < 0)
                    p[0x4544] = 14;
            }
        }
    }
}
