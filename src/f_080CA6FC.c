#include "prelude.h"
#undef EC

i32 func_080005D4(i32);
i32 func_0804EC10(i32,i32,i32,i32,i32,i32);
i32 *func_080CFA7C(i32);
i32 *func_080D3378(i32);
void func_080D30CC(void *,i32,void *);
void func_080CA6FC(i32 *obj,i32 a1,i32 a2,u16 a3,u16 a4,i32 a5) {
i32 temp; i32 *list; i32 *node; i32 *next;
i32 *volatile sp8; i32 *volatile spC; i32 *v;
temp=func_0804EC10(func_080005D4(0x1C),a1,a2,a3,a4,a5);
spC=(i32 *)obj[2];
node=func_080CFA7C(12);
if(node==NULL) node=func_080D3378(12);
if((u8 *)node+8!=NULL) node[2]=temp;
list=spC; next=(i32 *)list[1];
node[0]=(i32)list; node[1]=(i32)next; next[0]=(i32)node; list[1]=(i32)node; sp8=node;
v=(i32 *)obj[0];
func_080D30CC(v,temp,*(void **)(v[2]+16));
}
