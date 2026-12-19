#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F9798[];
void func_08050170(u8 *);
void func_0804EE6C(u8 *);
u32 func_080D3330(u8 *);
u8 func_0805055C(i32, i32);
void func_08050584(u8 *, u8 *, u8 *, u32);
void func_0805E594(u8 *, u8 *, i32);

/* Validate up to six text strings and render them at their layout positions. */
void func_08050204(u8 *window, u8 *text1, u8 *text2, u8 *text3, u8 *text4, u8 *text5, u8 *text6, u32 textFlags)
{
    u8 positions[6];
    u8 *position;
    i32 extraCount;
    u32 maxLength;
    i32 state;

    state = *(i32 *)(window + 8);
    if (state >= 0) {
        if (state <= 2)
            func_08050170(window);
        else if (state <= 6)
            func_0804EE6C(window + 0xD0);
    }

    extraCount = 4;
    maxLength = 12;
    if (text6 == 0) {
        extraCount = 3;
        if (text5 == 0) {
            extraCount = 2;
            if (text4 == 0) {
                maxLength = 26;
                if (text3)
                    extraCount = 1;
                else
                    extraCount = 0;
            }
        }
    }

    switch (extraCount) {
    default:
        extraCount = 0;
    case 4:
        if (text6 == 0 || func_080D3330(text6) > maxLength)
            text6 = D_080F9798;
    case 3:
        if (text5 == 0 || func_080D3330(text5) > maxLength)
            text5 = D_080F9798;
    case 2:
        if (text4 == 0 || func_080D3330(text4) > maxLength)
            text4 = D_080F9798;
    case 1:
        if (text3 == 0 || func_080D3330(text3) > maxLength)
            text3 = D_080F9798;
    case 0:
        if (text2 == 0 || func_080D3330(text2) > maxLength)
            text2 = D_080F9798;
        if (text1 == 0 || func_080D3330(text1) > maxLength)
            text1 = D_080F9798;
    }

    switch (extraCount) {
    case 4:
        *(position = positions + 0) = func_0805055C(extraCount, 6);
        func_08050584(window, position, text6, textFlags);
    case 3:
        *(position = positions + 1) = func_0805055C(extraCount, 5);
        func_08050584(window, position, text5, textFlags);
    case 2:
        *(position = positions + 2) = func_0805055C(extraCount, 4);
        func_08050584(window, position, text4, textFlags);
    case 1:
        *(position = positions + 3) = func_0805055C(extraCount, 3);
        func_08050584(window, position, text3, textFlags);
    case 0:
        *(position = positions + 4) = func_0805055C(extraCount, 2);
        func_08050584(window, position, text2, textFlags);
        *(position = positions + 5) = func_0805055C(extraCount, 1);
        func_08050584(window, position, text1, textFlags);
        break;
    default:
        extraCount = 0;
        break;
    }
    *(i32 *)(window + 0x15C) = extraCount;
    *(i32 *)(window + 0x158) = 1;
    *(i32 *)(window + 8) = 6;
    func_0805E594(window + 0x1C0, window + 0x160, 0);
}
