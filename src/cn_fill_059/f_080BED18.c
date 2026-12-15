#include "prelude.h"
#undef EC

i32 func_080087D0(void *);
i16 *func_08008920();
i32 func_08008B74(void *,i32);
i32 func_080BD974(void *);
void func_080BED18(u8 *p) {
 volatile i16 temp; i16 *q; i32 count=0;
 q=func_08008920(); temp=0x1640; *q=0x1640;
 func_080BD974(p); func_08008B74(p+0x580,0xBB);
 if(*(i32 *)(p+0x5A0)==2) {
 do { func_080087D0(p); func_080BD974(p); count++;
 if(count>120) *(i32 *)(p+0x5A0)=3;
 } while(*(i32 *)(p+0x5A0)==2);
 }
}
u8 *func_080BBC80(u8 *p,i32 count,i32 offset,u8 *src);
