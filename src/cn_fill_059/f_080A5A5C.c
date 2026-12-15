#include "prelude.h"
#undef EC

extern u8 D_08106F0C[],D_08106F14[];
i32 func_080A5610(void *, i32,i32,i32);
i32 sub_0803A8B8(i32,i32,i32,i32,i32);
void func_080A5B70(void *p);
void func_080A5D38(void *p);
void func_080A5A5C(void *p,i32 i) {
switch(*(i32*)((u8*)p+4)) {
case 36: case 37: func_080A5610(p,0x081067D4,D_08106F0C[i],8); break;
case 64: func_080A5610(p,0x081067D4,D_08106F14[i],4); break;
} *((u8*)p+41)=1;
}
i32 func_080A5E58(i32 *p);
