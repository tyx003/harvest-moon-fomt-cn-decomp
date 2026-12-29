#include "prelude.h"
#undef EC

i32 func_080A5610(void*,i32,i32,i32);
void func_080A5BCC(void*p);
void func_080A5D94(void*p){switch(*(i32*)((u8*)p+4)){
case 41:func_080A5610(p,0x0810666C,1,17);break;
case 42:func_080A5610(p,0x0810666C,16,17);break;
case 43:func_080A5610(p,0x0810666C,24,17);break;
default:return;
}*((u8*)p+41)=1;}
i32 func_080A44CC(void*);
i32 sub_080E4448(void*);
void *func_080A5EAC(u8*p,i32 v);
void *GetMapHeader(i32);
i32 DecompressHuffman(i32,i32);
void func_080A57F0(u8*p,i32 mode,i32 i);
