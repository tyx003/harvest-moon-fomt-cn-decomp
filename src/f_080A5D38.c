#include "prelude.h"
#undef EC

i32 func_080A5610(void *, i32,i32,i32);
i32 sub_0803A8B8(i32,i32,i32,i32,i32);
void func_080A5B70(void *p);
void func_080A5D38(void *p) {
switch(*(i32*)((u8*)p+4)) {
case 41: func_080A5610(p,0x08106684,1,17); break;
case 42: func_080A5610(p,0x08106684,16,17); break;
case 43: func_080A5610(p,0x08106684,24,17); break;
default: return;
} *((u8*)p+41)=1;
}
void func_080A5A5C(void *p,i32 i);
void func_080A5E58(i32 *p);
