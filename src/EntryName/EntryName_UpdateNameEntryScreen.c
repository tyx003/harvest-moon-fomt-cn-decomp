/* HMcn semantic names: generated ABI aliases */
#define EntryName_NameEntryCursor_Move func_080068D4
#define EntryName_AppendGlyph func_08006AC0
#define EntryName_DeleteCharacter func_08006BBC
#define EntryName_ValidateName func_08006C0C
#define EntryName_UpdateNameEntryScreen func_08006CB0
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
// 0x08006CB0 —— 名牌登记场景 UpdateNameEntryScreen（CN 560B；US 0x08006D18 508B，+52）
// 美版原文：harvest-moon-fomt-decomp-main/src/UpdateNameEntryScreen.c
// CN 差异（按 ROM 反汇编逐指令重建）：
//   1. 新增 lo[0]&4 分支：selection==2 则 *slot=test（(u8)(lo&2)，早于 bit1 分支算好；
//      字面量 2 被 CSE 成寄存器伪寄存器，跨越整条 fall-through 链在尾部 hi&2 处复用）；
//   2. 空白检查为 6 组半字 ==0x8151：源码形态为 blankChar=u16 变量先于 nameChars 赋值、
//      循环为指针递进（nameChars+=2）+ 计数器 i=10 每轮 -2 的 do-while（US 为单字节
//      '_'、i 递增计数）；
//   3. 尾部 hi&1 用 one 变量（与 accept 的 *doneFlag=one 共用 r7）；hi&2 用字面量 2；
//   4. 上滚上限 0x4550 != 5（US 11）；偏移 -0xC0（0x463C→0x457C 等）；
//      MusicPlaySongById→func_08008B74。
// agbcc 形态要点（MATCH 关键）：
//   a. lo 必须是 u8 lo[1] 数组（QImode subreg）：四个 bit 检查读 lo[0] 才会把 ands 输出
//      绑定到常量/one 的寄存器（levers B067）；改标量则绑定翻转、全盘错位；
//   b. blankChar 变量承接 0x8151（levers R011：常量进寄存器须变量掩码），赋值顺序
//      blankCount→blankChar→nameChars→i 对应 ROM 预头部三条指令的排布；
//   c. test 赋值语句须 do{}while(0) 包裹：否则 lo[0] 的赋值副本（变量伪寄存器）在
//      bit3 的读取处未被 cse 传播到取值伪寄存器，多出一条 adds rX,rY,#0 且常量 2 被
//      挤到 r6（包字后该副本消失、四读共享 r1、常量 2 落 r3）。
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_NameEntryCursor_Move(void *);
EC void EntryName_AppendGlyph(void *);
EC void EntryName_DeleteCharacter(void *, u8);
EC u32 EntryName_ValidateName(void *);
EC u32 SceneContext_InputGetRepeatKeys(void *);
EC void SoundManager_PlaySongById(void *, i32);

EC void EntryName_UpdateNameEntryScreen(u8 *screen)
{
    u32 keyFlags;
    u8 one;
    u8 lo[1];
    u8 test;
    i32 *doneFlag;
    i32 oldState;
    u8 index;
    u8 blankCount;
    i32 i;
    i32 selection;
    i32 *selectionSlot;
    u8 *nameChars;
    u16 blankChar;

    doneFlag = (i32 *)(screen + 0x457C);
    oldState = *doneFlag;
    if (oldState)
    {
        return;
    }
    EntryName_NameEntryCursor_Move(screen);
    keyFlags = SceneContext_InputGetRepeatKeys(screen);
    lo[0] = ((u8 *)(&keyFlags))[0];
    one = 1;
    if (lo[0] & one)
    {
        if (((i8)screen[0x4545]) <= 5)
        {
            SoundManager_PlaySongById(screen + 0x4534, 0x6a);
            EntryName_AppendGlyph(screen);
            return;
        }
        index = screen[0x4544];
        if (((i8)screen[0x4544]) <= 4)
        {
            selectionSlot = (i32 *)(screen + 0x4540);
            selection = *selectionSlot;
            if (selection == 2)
            {
                *selectionSlot = oldState;
            }
            else
            {
                selection++;
                goto set;
            }
        }
        else if (((u8)(index - 5)) <= 4)
        {
            selectionSlot = (i32 *)(screen + 0x4540);
            selection = *selectionSlot;
            if (selection == 0)
            {
                selection = 2;
            }
            else
            {
                selection--;
            }
        set:
            *selectionSlot = selection;
        }
        else
        {
            goto check;
        }
        screen[0x4577] = 1;
        SoundManager_PlaySongById(screen + 0x4534, 0xca);
        return;
    check:
        if ((u8)EntryName_ValidateName(screen))
        {
            goto accept;
        }
        goto error;
    }
    do { test = lo[0] & 2; } while (0);
    if (test)
    {
        if (screen[0x4550])
        {
            --screen[0x4550];
            index = screen[0x4550];
            EntryName_DeleteCharacter(screen, index);
            SoundManager_PlaySongById(screen + 0x4534, 0x6c);
            return;
        }
        else
        {
            blankCount = 0;
            blankChar = 0x8151;
            nameChars = screen + 0x455C;
            i = 10;
            do
            {
                u16 ch = (nameChars[0] << 8) | nameChars[1];
                if (ch == blankChar)
                {
                    ++blankCount;
                }
                nameChars += 2;
                i -= 2;
            } while (i >= 0);
            if (blankCount == 6)
            {
            error:
                SoundManager_PlaySongById(screen + 0x4534, 0xc7);
                return;
            }
            index = 0;
        }
    erase:
        EntryName_DeleteCharacter(screen, index);
        SoundManager_PlaySongById(screen + 0x4534, 0x6c);
        return;
    }
    if (lo[0] & 4)
    {
        selectionSlot = (i32 *)(screen + 0x4540);
        selection = *selectionSlot;
        if (selection == 2)
        {
            *selectionSlot = test;
        }
        else
        {
            selection++;
            *selectionSlot = selection;
        }
        screen[0x4577] = 1;
        SoundManager_PlaySongById(screen + 0x4534, 0xca);
        return;
    }
    if (lo[0] & 8)
    {
        if ((((i8)screen[0x4545]) == 6) && (((i8)screen[0x4544]) > 9) && (((i8)screen[0x4544]) <= 14))
        {
            if ((u8)EntryName_ValidateName(screen))
            {
                do { accept: *doneFlag = one; } while (0);
            }
            SoundManager_PlaySongById(screen + 0x4534, 0xc5);
            return;
        }
        screen[0x4544] = 12;
        screen[0x4545] = 6;
        SoundManager_PlaySongById(screen + 0x4534, 0xcb);
        return;
    }
    else if (((u8 *)(&keyFlags))[1] & 2)
    {
        if (screen[0x4550])
        {
            --screen[0x4550];
        }
        SoundManager_PlaySongById(screen + 0x4534, 0xcb);
    }
    else if (((u8 *)(&keyFlags))[1] & one)
    {
        if (screen[0x4550] != 5)
        {
            ++screen[0x4550];
        }
        SoundManager_PlaySongById(screen + 0x4534, 0xcb);
    }
}
