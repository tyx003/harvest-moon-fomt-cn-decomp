#include "prelude.h"
#include "gbaio.h"
#undef EC

extern u8 D_080E8628[];i32 func_080CCD88(void *);
void *func_080CD9AC(void *p);
void func_080CD5BC(void *p,i32 n);
void func_080CDD20(i32 *,i32,i32,u16,i32,i32);
void func_080CE36C(i32 *p,i32 n){*(i32*)((u8*)p+0xbc)=n;func_080CDD20(p,n+1,(MEM_VRAM + 0xF0F6),32,0,32);}
