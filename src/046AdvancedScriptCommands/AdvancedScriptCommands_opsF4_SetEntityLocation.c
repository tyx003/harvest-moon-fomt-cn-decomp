/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_opsF4_SetEntityLocation func_080141EC
#include "prelude.h"
/* ABI: D_080D76C0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_080D76C0();

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
void _call_via_r2(void*,i32,void*);
u8 _call_via_r1(void*,void*);
void D_0803CB10(void*,void*,u8);
static inline u32 mask(u32 v,u32 m) {u32 t=m;t&=v;return t;}
static inline void send(u8 f,u8 *p,u8 *r){D_0803CB10(r,p,f);}
static inline void update(u8*r,u8*p,void**q) {
 i32 f=0; u8 b; u8 *volatile *slot;
 b=_call_via_r1(*q,F(*(void**)*q,void*,176)); slot=(u8 *volatile *)(p+140);
 if(b || mask((u32)(F(*slot,u16,18)<<21)>>26,1)) f=1;
 send(f,*slot+16,r+8);
}
void AdvancedScriptCommands_opsF4_SetEntityLocation(void*arg,i32 a) {
 u8*p=F(arg,u8*,4);void **q=(void**)(p+168);u8*r;
 _call_via_r2(*q,a,F(*(void**)*q,void*,188));
 r=F(p,u8*,180);
 if(r) {u8*t=r;update(t,p,q);}
 D_080D76C0(p);
}
