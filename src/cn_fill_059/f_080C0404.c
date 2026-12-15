#include "prelude.h"
#undef EC

/* Second minigame scene (draw family func_080BD96C, driven by
 * MinigameScene2Main): pick the actor's next animation sequence id. The
 * base id is a u16 from D_08107AAA, chosen by the game state word +0x5A0
 * and (state 3) sub-state word +0x5A4: flags +0x612 / +0x611 / +0x60A give
 * entries 0 / 2 / 0, the pair (byte +0x609, word +0x5AC) indexes entries
 * 3..10 (byte*4 + word + 3), a one-shot latch at +0x60F returns the default
 * entry 3 once, and otherwise a coin flip (bit 15 of func_080D099C()) picks entry 1
 * or 2. 84 * the variant word at +0x614 is then added so the same entry
 * offsets address each actor variant's block of sequences. The caller
 * applies the result with SetAnimationSequence. */
extern u16 D_08107AAA[];
i32 func_080D099C(void);
#define F(o,t) (*(t *)(p+(o)))
u16 func_080C0404(u8 *p){
i32 state; u32 tmp; u16 animId;
state=F(0x5A0,i32);
switch(state){
default: animId=D_08107AAA[3]+84*F(0x614,i32); break;
case 0:
if(F(0x612,u8)) animId=D_08107AAA[0]+84*F(0x614,i32);
else if(F(0x611,u8)) animId=D_08107AAA[2]+84*F(0x614,i32);
else {animId=D_08107AAA[(F(0x609,u8)*4+3+F(0x5AC,i32))]+84*F(0x614,i32);}
break;
case 3:
switch(F(0x5A4,i32)){
default: animId=D_08107AAA[3]+84*F(0x614,i32);break;
case 0:animId=D_08107AAA[(F(0x609,u8)*4+3+F(0x5AC,i32))]+84*F(0x614,i32);break;
case 1:
tmp=(u32)(p+0x60F);
if(*(u8*)tmp){*(u8*)tmp=0;animId=D_08107AAA[3]+84*F(0x614,i32);}
else if(F(0x60A,u8)) animId=D_08107AAA[0]+84*F(0x614,i32);
else { tmp=func_080D099C(); tmp<<=16; tmp>>=31; animId=D_08107AAA[tmp+1]+84*F(0x614,i32); }
break;
}break;
}return animId;
}
