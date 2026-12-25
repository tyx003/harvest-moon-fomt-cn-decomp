/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode0C_WaitForEntityMovement func_08012094
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
void sub_08033B98(void *,u8,i32,i32);
i32 sub_08008CE4(void *);
void MusicPlaySongById(void *,u16);
void sub_08008B9C(void *,u32);
void sub_08008BC4(void *,u32);
void sub_080123A0(void *p,i32 a,i32 b,i32 c);
void Script_PlaySong(void *p,i32 mode,u32 value);
void sub_08012250(void *p,i32 a,i32 x,i32 y);
void ScriptEntityOps_Opcode0C_WaitForEntityMovement(void *p,i32 a) {
 void *base=F(p,void *,4); void **q=F(base,void **,0xA8); void *r;
 r=_call_via_r2(q,a,F(*q,i32,0x40));
 F(base,void *,0xE4)=r;
 if(r) F((u8 *)base+0xE4,i32,-0x48)=22;
}
