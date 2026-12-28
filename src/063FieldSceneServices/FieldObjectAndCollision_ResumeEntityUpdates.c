/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_ResumeEntityUpdates func_0801D6DC
#include "prelude.h"

i32 _call_via_r1(void *, i32);
void FieldObjectAndCollision_ResumeEntityUpdates(u8 *p) {
 void **it; void *first; void *obj; void *end;
 p[0x103C]=0;
 if ((*(u8 **)(p+0x1038))[0x34C4]) {
 first=*(void **)(p+8);
 _call_via_r1(first,(*(i32 **)((u8*)first+0x14))[9]);
 return;
 }
 it=(void **)(p+8); end=p+0x198;
 if((void *)it!=end) do {
 obj=*it;
 if(obj) _call_via_r1(obj,(*(i32 **)((u8*)obj+0x14))[9]);
 ++it;
 }while((void *)it!=end);
}
