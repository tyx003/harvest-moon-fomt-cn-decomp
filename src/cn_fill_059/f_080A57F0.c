#include "prelude.h"
#undef EC

i32 func_080A5610(void*,i32,i32,i32);
void func_080A5BCC(void*p);
void func_080A5D94(void*p);
i32 func_080A44CC(void*);
i32 sub_080E4448(i32);
void *func_080A5EAC(u8*p,i32 v);
void *func_080A40D0(i32);
i32 func_080D07E4(i32,i32);
void func_080A57F0(u8*p,i32 mode,i32 i){
i32 *q; i32 *r;
r=func_080A40D0(*(i32*)(p+4));
{i32 first=r[1]; i*=4; p+=28; p+=i; q=(i32*)p;
func_080D07E4(first,*q);}
switch(mode){case 0:case 1:case 2:func_080D07E4(r[1],*q);break;
case 3:func_080D07E4(r[2],*q);break;}
}
