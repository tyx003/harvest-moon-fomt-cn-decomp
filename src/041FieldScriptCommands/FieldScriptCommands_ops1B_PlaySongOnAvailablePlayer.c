/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer func_08012334
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
void SoundManager_PlaySongById(void *, u16);

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void *_call_via_r2(void **,i32,i32);
void sub_08033B98(void *,u8,i32,i32);
i32 D_08008CD8(void *, ...);
void D_08008B90(void *,u32);
void D_08008BB8(void *,u32);
void sub_080123A0(void *p,i32 a,i32 b,i32 c);
static inline void *selectFirst(void **it,void **end) {
 if(it!=end) {do {if(!(u8)D_08008CD8(*it)) return *it; ++it;}while(it!=end);}
 return end[-1];
}
void FieldScriptCommands_ops1B_PlaySongOnAvailablePlayer(void *p,i32 mode,i32 value) {
 void *base=(u8 *)F(p,void *,4)+0xD0;
 void *q=selectFirst(F(base,void **,0),F(base,void **,4));
 u16 v=value;
 switch(mode) {case 0:SoundManager_PlaySongById(q,v);break;case 1:D_08008B90(q,v);break;case 2:D_08008BB8(q,v);break;}
}
void sub_08012250(void *p,i32 a,i32 x,i32 y);
void sub_080121D8(void *p,i32 a);
