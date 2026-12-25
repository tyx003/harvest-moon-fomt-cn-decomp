/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset func_0801210C
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
void D_08033918(void *,u8,i32,i32);
i32 sub_08008CE4(void *);
void MusicPlaySongById(void *,u16);
void sub_08008B9C(void *,u32);
void sub_08008BC4(void *,u32);
void sub_080123A0(void *p,i32 a,i32 b,i32 c);
void Script_PlaySong(void *p,i32 mode,u32 value);
void ScriptEntityOps_Opcode15_ShowHarvestSpriteEffectAtOffset(void *p,i32 a,i32 x,i32 y) {
 void **q=F(F(p,void *,4),void **,0xA8); void *r;
 r=_call_via_r2(q,a,F(*q,i32,0x40));
 if(r) {i32 xx=F(r,i16,0xA),yy=F(r,i16,0xE); xx+=x;yy+=y; D_08033918(r,F(r,u8,0x30),xx,yy);}
}
void sub_080121D8(void *p,i32 a);
