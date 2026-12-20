#include "prelude.h"
#undef EC

void func_080A3050(void *, i32, i32, i32, i32);
i32 func_080D0680(i32, i32);

void func_080A2FC0(i32 obj, i32 x, i32 style, i32 value, i32 places, i32 suffix) {
    i32 power, digit, started;

    power = places;
    started = 0;
    if (power > 1) {
        power--;
        digit = 10;
        while (power > 1) {
            digit *= 10;
            power--;
        }
        power = digit;
    } else {
        power = 1;
    }
    while (power > 0) {
        if (power == 1) {
            started = 1;
        }
        digit = func_080D0680(value, power);
        if (digit != 0 || started != 0) {
            func_080A3050((void *)obj, x, style, digit, suffix);
            started = 1;
        }
        x += 16;
        value -= digit * power;
        power = func_080D0680(power, 10);
    }
}
