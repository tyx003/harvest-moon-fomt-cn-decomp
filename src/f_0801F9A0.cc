#include "prelude.h"

/* CN 0x0801F9A0 block (48 B) is four adjacent 12-byte "arg + constant" helpers;
   the US region (0x0801FC20..0x0801FC50) has the same four functions. */

extern "C" i32 func_0801F9A0(i32 arg0) {
    return arg0 + 0xF34;
}

extern "C" i32 func_0801F9AC(i32 arg0) {
    return arg0 + 0xF04;
}

extern "C" i32 func_0801F9B8(i32 arg0) {
    return arg0 + 0xED4;
}

extern "C" i32 func_0801F9C4(i32 arg0) {
    return arg0 + 0xEA4;
}
