#include "prelude.h"
#include "gbaio.h"
#undef EC

i32 func_080D0340(void);
i32 func_080D0398(i32,i32);
i32 func_080D042C(i32*);
#define F(p,o) (*(i32*)((u8*)(p)+(o)))
void func_080CFB74(void) {
 i32 cmd[8]; i32 z; void *p=*(void**)(MEM_IWRAM + 0x420);
 z=F(p,0);
 if(z==0) {
 F(p,0)=1; F(p,0x14)=z; F(p,0x18)=z; F(p,0x1c)=z; F(p,0x20)=1;
 F(p,0x180)=z; F(p,0x184)=z; F(p,0x17c)=z; F(p,0xc)=z; F(p,0x10)=z;
 cmd[0]=z; func_080D042C(cmd); func_080D0398(0,0); func_080D0340();
 }
}
i32 GetHeapAllocationSize(u8 *p);
typedef struct HeapBlock {u32 size,used; struct HeapBlock *prev,*next;} HeapBlock;
void func_080CFAD0(void *ptr);
void func_080CFCD8(void);
