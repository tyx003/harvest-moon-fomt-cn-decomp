#include "prelude.h"
#undef EC

/* identical to sub_0801FD20 (matched), with its names changed by decomp.wtf */
extern i32 func_080A54D4(i32);
extern u8 D_080E629C[];
static inline void **slots(void *p) { return (void **)((u8 *)p+8); }
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 sub_0801FD50(void *p);
void func_080AD58C(void *p, i32 i) {
 void **slot=slots(p)+i; void *obj=*slot;
 if(obj) { ((void (*)(void *,i32))F(F(obj,void *,20),void *,8))(obj,3); *slot=0; }
}

typedef struct __attribute__((packed)) { unsigned short id:10; unsigned int x:16; unsigned int y:16; } Packed;
void *sub_0801FD8C(void *p,i32 v,Packed *data);
void *sub_0801FD08(void *p,i32 i);
