#include "prelude.h"

i32 D_08008CD8(i32);
void func_08008C00(i32,i32);
i32 func_08016518(void *p) {
i32 q=*(i32 *)((u8 *)p+4)+0xBC;
i32 result;
if ((u8)D_08008CD8(q)) {func_08008C00(q,5); result=1;}
else result=0;
return result;
}
