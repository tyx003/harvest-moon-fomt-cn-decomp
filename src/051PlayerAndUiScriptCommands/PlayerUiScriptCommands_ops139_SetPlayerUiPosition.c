/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops139_SetPlayerUiPosition func_08016C58
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
i32 _call_via_r1(void *,i32);
i32 sub_08014D70(void *p);
i32 sub_08014D90(void *p);

void sub_08014BEC(void *p);
void PlayerUiScriptCommands_ops139_SetPlayerUiPosition(void *p,i32 a,i32 b,i32 c,i32 d,u16 e) {
 void *q=F(F(p,void *,4),void *,168);
 ((void (*)(void *,i32,i32,i32,i32,u32))F(F(q,void *,0),void *,352))(q,a,b,c,d,e);
}
