#include "prelude.h"
#include "gbaio.h"
#undef EC

i32 func_080D0340(void);
i32 func_080D0398(i32,i32);
i32 func_080D042C(i32*);
#define F(p,o) (*(i32*)((u8*)(p)+(o)))
void func_080CFB74(void);
i32 GetHeapAllocationSize(u8 *p);
typedef struct HeapBlock {u32 size,used; struct HeapBlock *prev,*next;} HeapBlock;
void func_080CFAD0(void *ptr);
void func_080CFCD8(void) {
 struct {i32 words[7]; u16 tail,pad;} cmd;
 F(*(void**)(MEM_IWRAM + 0x420),0x14)=1;
 cmd.words[0]=1; func_080D042C(cmd.words);
 cmd.words[0]=3; cmd.words[4]=(i32)(*(u8**)(MEM_IWRAM + 0x420)+0x24);
 cmd.words[6]=2; cmd.tail=0; func_080D042C(cmd.words);
}
