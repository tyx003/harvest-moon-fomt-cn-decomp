/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTaskQueue func_08008948
#include "prelude.h"
#undef EC

i32 func_080005D4(i32); i32 func_0804E880(i32,i32,i32,i32,i32,i32,i32); i32 *func_080CFA7C(i32); i32 *func_080D3378(i32); void *SceneContext_GetTaskQueue(i32); void func_080D30CC(void*,i32,void*);
static inline i32 *listhead(void *p) { return ((i32**)p)[1]; }
void func_080CDC90(i32 *obj,i32 a1,u16 a2,i32 a3,i32 a4,u16 a5,i32 a6) {
i32 temp; i32 *list; i32 *node; i32 *next; i32 * volatile spC; i32 * volatile sp10; void *v;
temp=func_0804E880(func_080005D4(32),a1,a2,a3,a4,a5,a6);
sp10=listhead((u8*)obj+0xC0);
node=func_080CFA7C(12); if(!node) node=func_080D3378(12);
if((u8*)node+8 != NULL) node[2]=temp;
list=sp10; next=(i32*)list[1];
node[0]=(i32)list;node[1]=(i32)next;next[0]=(i32)node;list[1]=(i32)node;
spC=node; v=SceneContext_GetTaskQueue(obj[0]);
func_080D30CC(v,temp,*(void**)(*(u8**)((u8*)v+8)+16)); }
