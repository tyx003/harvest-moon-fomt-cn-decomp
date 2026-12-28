/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules func_08014AAC
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
i32 _call_via_r1(void *,i32);
void NpcWorldScriptCommands_opsFE_RefreshAllNpcSchedules(void *p) {
 void *base=F(p,void *,4); u32 i=1; void ***slot=(void ***)((u8 *)base+168);
 do {void **o=*slot; void **q=_call_via_r2(o,i,F(*o,i32,64));
 if(q) _call_via_r2(q,3,F(q[5],i32,60));
 i++;}while(i<=35);
}
