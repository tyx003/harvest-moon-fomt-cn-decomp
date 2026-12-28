/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_SuspendEntityUpdates func_0801D660
#include "prelude.h"

i32 _call_via_r1(void *, i32);
void FieldObjectAndCollision_SuspendEntityUpdates(u8 *p) {
 void **it; void **it2; void *obj; void *obj2; void *end; void *end2;
 p[0x103C]=1;
 if ((*(u8 **)(p+0x1038))[0x34C4]) {
 it=(void **)(p+8); end=p+0x198;
 if((void *)it!=end) do {
 obj=*it;
 if(obj) _call_via_r1(obj,(*(i32 **)((u8*)obj+0x14))[8]);
 ++it;
 }while((void *)it!=end);
 } else {
 it2=(void **)(p+8); end2=p+0x198;
 if((void *)it2!=end2) do {
 obj2=*it2;
 if(obj2) _call_via_r1(obj2,(*(i32 **)((u8*)obj2+0x14))[8]);
 ++it2;
 }while((void *)it2!=end2);
 }
}
