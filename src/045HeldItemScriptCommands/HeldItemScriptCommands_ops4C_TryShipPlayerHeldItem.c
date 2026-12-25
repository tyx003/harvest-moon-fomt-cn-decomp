/* HMcn semantic names: generated ABI aliases */
#define HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem func_08014000
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
i32 _call_via_r1(void *,i32);
i32 sub_08014120(void *p);
i32 HeldItemScriptCommands_ops4C_TryShipPlayerHeldItem(void *p) {
 void **q; void *v; void *base; i32 result;
 base=F(p,void *,4);
 q=F(base,void **,0xA8);
 v=_call_via_r2(q,0,F(*q,i32,0x40));
 if ((u8)_call_via_r1(v,F(F(v,void *,0x14),i32,0x48))) {F(base,i32,0x9C)=25;result=1;} else result=0;
 return result;
}
