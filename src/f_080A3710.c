#include "prelude.h"
#undef EC

i32 func_080D0688(i32,i32);
i32 func_080D099C(void);
void sub_0803B488(void *p,i32 x,i32 y);
typedef struct {i32 w[5];} Copy20;
void *sub_0803B468(void *p,void *src,i32 x,i32 y);
u32 func_080D3330(void*);
void func_080D314C(void*,void*,u32);
void sub_080D3B74(void*,void*);
void sub_0803B6CC(u8 *p,i32 i,void *src);
extern u8 D_080E76E8[];
void *func_080A3710(i32 *p,i32 *src,i32 v) {
 i32 x;
 p[0]=(i32)D_080E76E8; x=*src; *src=0;p[1]=x;p[2]=v;
 return p;
}
