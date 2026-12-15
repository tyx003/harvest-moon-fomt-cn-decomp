#include "prelude.h"
#undef EC

i32 func_080D0508(void);
i32 func_080D0560(i32,i32);
i32 func_080D05FC(i32*);
#define F(p,o) (*(i32*)((u8*)(p)+(o)))
void func_080CFD3C(void);
i32 func_080CFB3C(u8 *p) { i32 result; if(p) result=*(i32*)(p-16); else result=0; return result; }
typedef struct HeapBlock {u32 size,used; struct HeapBlock *prev,*next;} HeapBlock;
void func_080CFC98(void *ptr);
void func_080CFEA0(void);
