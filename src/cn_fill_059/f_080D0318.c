#include "prelude.h"
#undef EC

void func_080D02D8(i32);
void func_080D0318(i32 arg) {
 *(i32 *)(*(u8 **)0x03000420+0x17C)=1;
 func_080D02D8(arg);
 *(i32 *)(*(u8 **)0x03000420+0x17C)=0;
}
