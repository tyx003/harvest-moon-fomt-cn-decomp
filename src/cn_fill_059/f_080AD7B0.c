#include "prelude.h"
#undef EC

typedef struct TextState {
    u32 state;
    u16 rate, accumulator;
    u8 *text;
    void *resolver;
    u8 *insert;
    u8 buffer[32];
} TextState;
typedef struct TextResult {
    u8 ok;
    u8 pad[3];
    u8 text[32];
} TextResult;
u32 func_080AD978(void *);
void func_080D32E0(void *, const void *);
static inline u8 check(void *object, u32 offset) {
    return ((u8 (*)(void *))(*(u32 **)object)[offset / 4])(object);
}
static inline u8 emit(void *writer, u32 code) {
    return ((u8 (*)(void *, u32))(*(u32 **)writer)[3])(writer, code);
}
static inline TextResult resolve(void *resolver, u32 code) {
    return ((TextResult (*)(void *, u32))(*(u32 **)resolver)[3])(resolver, code);
}

/* Advance text output, handling control codes and resolved insertions. */
u32 func_080AD7B0(TextState *printer, void *writer, void *control) {
    TextResult result;
    u32 printAll;
    u32 remaining;
    u8 *cursor;
    u32 code;
    u32 byte;

    printAll = 0;
    remaining = func_080AD978(printer);
    if (printer->state == 2) {
        if (!check(control, 20))
            remaining = 0;
        else
            printer->state = 1;
    } else {
        u32 enabled;
        u32 flag;
        goto compute;
pause:
        printer->state = 2;
        goto done;
compute:
        enabled = 0;
        flag = check(control, 12);
        if (printer->rate == 0)
            flag |= 1;
        if (flag)
            enabled = 1;
        printAll = enabled;
    }
    cursor = printer->insert;
    if (!cursor)
        cursor = printer->text;
    code = 0;
    while (cursor && (printAll || remaining) && !check(writer, 28)) {
        byte = *cursor++;
        switch (byte) {
        default:
            if (byte > 31) {
                code |= byte;
                if (emit(writer, code)) {
                    code = 0;
                    if (remaining)
                        remaining--;
                } else if (printer->resolver && !printer->insert) {
                    result = resolve(printer->resolver, code);
                    if (result.ok) {
                        code = 0;
                        func_080D32E0(printer->buffer, result.text);
                        printer->text = cursor;
                        printer->insert = printer->buffer;
                        cursor = printer->buffer;
                    } else
                        code <<= 8;
                } else
                    code <<= 8;
            }
            break;
        case 0:
            if (printer->insert) {
                printer->insert = 0;
                cursor = printer->text;
            } else {
                cursor = 0;
                goto done;
            }
            break;
        case 13:
            check(writer, 16);
            if (remaining)
                remaining--;
            break;
        case 10:
            check(writer, 20);
            if (remaining)
                remaining--;
            break;
        case 12:
            check(writer, 24);
            if (remaining)
                remaining--;
            break;
        case 5:
            if (check(control, 16)) {
                goto pause;
            }
            break;
        }
    }
done:
    if (printer->insert)
        printer->insert = cursor;
    else {
        printer->text = cursor;
        if (!cursor)
            printer->state = 0;
    }
    return printer->state;
}
