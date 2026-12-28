/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction func_08016ADC
#include "prelude.h"
#include "gbaio.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 _call_via_r1(void*,i32);
void *_call_via_r2(void **,i32,i32);
i32 sub_08008CE4(i32);
i32 sub_08008C0C(i32,i32);
i32 sub_080167C0(void *p);
i32 sub_080167E0(void *p);
i32 Script_FadeOutBGM(void *p);
void PlayerUiScriptCommands_ops66_FadeOutBgmForPlayerInteraction(void *p) {
void *b=F(p,void*,4);void **q=F(b,void**,0xA8);
void *r=_call_via_r2(q,0,F(*q,i32,0x40));
u8 *dst=*(u8 **)(MEM_IWRAM + 0x40C)+0x36C;
u16 id=F(r,u16,4);
void *item=F(b,void*,0x8C);
*dst=1;F(dst,i32,4)=id;F(dst,u16,8)=F(item,u16,0x12);
}
