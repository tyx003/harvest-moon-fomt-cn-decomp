#include "prelude.h"
#undef EC

extern i32 func_080BC708(i32);
extern u8 D_080E629C[];
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_080C07A0(void *p) { return func_080BC708(F(p,i32,4)); }
void sub_0801FD20(void *p, i32 i);
void sub_0801FD8C(void *p,i32 v,void *data);
void *sub_0801FD08(void *p,i32 i);
