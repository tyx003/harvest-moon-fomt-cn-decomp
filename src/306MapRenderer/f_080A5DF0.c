#include "prelude.h"
#undef EC

extern u8 D_08106C0C[];
void func_080A5610(void*, void*, i32, i32);
void func_080A5DF0(void*p, i32 arg1){
    switch(*(i32*)((u8*)p+4)){
    case 0x40:
        func_080A5610(p,D_08106C0C,1,0xD);
        break;
    case 0x24:
        func_080A5610(p,D_08106C0C,1,0x11);
        break;
    case 0x25:
        func_080A5610(p,D_08106C0C,1, arg1 == 0 ? 0x11 : 0xD);
        break;
    default: return;
    }
    *((u8*)p+0x29) = 1;
}
