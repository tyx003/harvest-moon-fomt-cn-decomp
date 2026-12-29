#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0680(i32, i32);
void func_08057AC4(i32, i32, i32, i32);

void func_08057A40(volatile i32 arg0, i32 arg1, i32 arg2, i32 arg3, i32 arg4) {

    i32 divisor;
    i32 offset, tmp;
    i32 spacing,tmp2;
    i32 digit;


    divisor = 100;
    tmp=0;
    if(arg4) tmp=12;
    tmp2=8;
    if(!arg4) tmp2=16;
    offset=tmp; spacing=tmp2;

    do {
        digit = func_080D0680(arg3, divisor);
        func_08057AC4(arg0, arg1, arg2, digit + offset);
        arg1 += spacing;
        arg3 -= digit * divisor;
        divisor = func_080D0680(divisor, 10);
        if (divisor == 1) {
            func_08057AC4(arg0, arg1, arg2 + spacing, offset + 10);
            arg1 += 8;
        }
    } while (divisor > 0);
}
