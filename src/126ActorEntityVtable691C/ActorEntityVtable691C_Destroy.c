#include "prelude.h"

#define ActorEntityVtable691C_Destroy func_08039754
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();

void func_08000608(void *);
void func_0809AB5C(void *, void *);
void _call_via_r2(void *, i32, void *);
void ActorEntityVtable691C_Destroy(u8 *p,i32 flags){i32 pos[2]; void *field; void **cur; void **begin; void **saved; void *owned;
*(i32*)(p+20)=0x080E691C;field=*(void**)(p+52);func_08031F04(pos,p);func_0809AB5C(field,pos);
begin=(void**)(p+56);if(begin){cur=(void**)(p+76);if(begin!=cur){saved=begin; do{--cur;func_08000608(*cur);}while(saved!=cur);}}
*(i32*)(p+20)=0x080E5690;owned=*(void**)(p+16);if(owned)_call_via_r2(owned,3,*(void**)((u8*)*(void**)((u8*)owned+4)+8));if(flags&1)func_08000608(p);}
