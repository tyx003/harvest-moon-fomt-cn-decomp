#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D0298(void) {
u32 *p=*(u32 **)(MEM_IWRAM + 0x41C);
if(p[0]==1 && p[1]<=2){
(void)REG_JOY_RECV;
REG_JOY_TRANS=(*(u32 **)(MEM_IWRAM + 0x420))[1];
REG_JOYSTAT=0x20;
p[1]++;
}
}
