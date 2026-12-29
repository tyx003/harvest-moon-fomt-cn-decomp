#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern char D_080F9798[]; /* empty string (first byte 0); also the 8x6 choice cursor-code table */
u32 func_080D3330(const char *s);
void func_0804EE6C(void *p);   /* reset choice-list sub-object */
u8 func_0805055C(i32 layout, i32 slot); /* cursor code: D_080F9798[layout*6 + slot] */
void func_08050584(void *obj, u8 *code, const char *str, i32 arg); /* add one choice line */
void func_0805E594(void *a, void *b, i32 c);

static inline void PutChoiceLine(u8 *obj, u8 code, u8 *codeSlot, const char *str, i32 arg)
{
    *codeSlot = code;
    func_08050584(obj, codeSlot, str, arg);
}

/* func_080503F0 "ShowChoiceDialog": opens a dialog with 3-5 choice lines and
 * starts its window. Lines top to bottom are choice0, choice1 (optional;
 * NULL drops to 4 lines), choice2 (NULL drops to 3), choice3, choice4.
 * Lines longer than the layout's limit (0xC, or 0x1A for 3 lines) and NULL
 * lines become the empty string. Each line below the first gets a cursor
 * glyph code from func_0805055C(layout, slot); layout is 7/6/5 by line count.
 * Choice-list state: object+0xD0, results at +0x158/+0x15C, window at
 * +0x1C0/+0x160; word +0x8 = 6 marks the dialog busy. */
void func_080503F0(u8 *obj, const char *choice0, const char *choice4, const char *choice3, const char *choice2, const char *extraChoice, i32 arg)
{
    u8 codes[4];
    u8 last;
    i32 layout;
    u32 maxLen;
    const char *choice1 = extraChoice;

    if (choice0 == NULL || func_080D3330(choice0) > 0x1C)
        choice0 = D_080F9798;
    layout = 7;
    maxLen = 0xC;
    if (choice1 == NULL) {
        layout = 6;
        if (choice2 == NULL) {
            maxLen = 0x1A;
            layout = 5;
        }
    }
    switch (layout) {
    default:
        layout = 5;
    case 7:
        if (choice1 == NULL || func_080D3330(choice1) > maxLen)
            choice1 = D_080F9798;
    case 6:
        if (choice2 == NULL || func_080D3330(choice2) > maxLen)
            choice2 = D_080F9798;
    case 5:
        break;
    }
    if (choice3 == NULL || func_080D3330(choice3) > maxLen)
        choice3 = D_080F9798;
    if (choice4 == NULL || func_080D3330(choice4) > maxLen)
        choice4 = D_080F9798;
    func_0804EE6C(obj + 0xD0);
    PutChoiceLine(obj, 0, &codes[0], choice0, arg);
    switch (layout) {
    case 7:
        PutChoiceLine(obj, func_0805055C(7, 4), &codes[1], choice1, arg);
    case 6:
        PutChoiceLine(obj, func_0805055C(layout, 3), &codes[2], choice2, arg);
    case 5:
        PutChoiceLine(obj, func_0805055C(layout, 2), &codes[3], choice3, arg);
        PutChoiceLine(obj, func_0805055C(layout, 1), &last, choice4, arg);
        break;
    default:
        layout = 5;
        break;
    }
    *(i32 *)(obj + 0x15C) = layout;
    *(i32 *)(obj + 0x158) = 1;
    *(i32 *)(obj + 0x8) = 6;
    func_0805E594(obj + 0x1C0, obj + 0x160, 0);
}
