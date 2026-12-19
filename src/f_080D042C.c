#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D02D0(void);
i32 func_080D0706(i32,i32);
void func_080D0310(void);
void func_080D0338(void);
void func_080D035C(void);
typedef struct {i32 words[8];} Cmd;
void func_080D042C(Cmd *arg) {
 u8 *p=*(u8 **)(MEM_IWRAM + 0x420);
 *(i32 *)(p+0x38)=func_080D0706(*(i32 *)(p+0x38)+1,10);
 arg->words[1]=0;
 arg->words[2]=0;
 *(Cmd *)(p+(*(i32 *)(p+0x38)<<5)+0x3C)=*arg;
}
