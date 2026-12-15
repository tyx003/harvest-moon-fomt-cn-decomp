#include "prelude.h"
#undef EC

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
static inline i32 getx(u8 *p){return *(i32 *)(p+664);} void func_080CD5BC(u8 *p,i32 v){u8 *b=F(p,u8 *,0);F(p,i32,12)=getx(F(b,u8 *,120));F(p,i32,16)=getx(F(b,u8 *,124))+9;F(p,i32,8)=F(p,i32,4);F(p,i32,4)=v;}
