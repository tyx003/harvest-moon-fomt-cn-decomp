/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_ClearFarmFieldEffect func_0801C430
#include "prelude.h"
#include "gbaio.h"

void sub_0801C0F4(u8 *p,u8 v);
void _call_via_r2(void*,i32,void*);
static inline void destroySlot(void *p) { if(p) _call_via_r2(p,3,*(void **)(*(u8 **)((u8*)p+0x24)+8)); }
void FarmFieldActions_ClearFarmFieldEffect(u8 *p,i32 index) {
i8 *entry=*(i8 **)(MEM_IWRAM + 0x40C); void **slot; void *zero;
entry+=0x4DC; entry+=index*12;
*entry &= ~3;
p+=0x10B0; slot=(void **)(p+index*4); zero=0;
if(zero != *slot) destroySlot(*slot);
*slot=zero;
}
