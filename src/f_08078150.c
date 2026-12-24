/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 words[8];} Result;
i32 SceneContext_GetResourceQueue(void *);
i32 SceneContext_GetTaskQueue(void *);
void func_08077960(void *);
void func_08075744(void *,i32,void *,i32,i32);
void *func_080D314C(void *,const void *,u32);
void func_0803C58C(void *,i32,i32,i32,i32);
void func_08078150(void *arg0) {
u8 *p=arg0;
void **cur, **end, **bounds;
Result buf;
func_08077960(p);
bounds=(void **)(p+0x1cc);
cur=bounds[0]; end=bounds[1];
while(cur!=end) {
i32 value; void **entry; void *vt; u32 idx; u8 *base; u16 val; u8 *bp;
value=SceneContext_GetResourceQueue(p);
entry=*(void ***)((u8*)cur+8);
vt=*entry;
idx=*(u16*)((u8*)cur+20);
idx*=4;
base=*(u8**)((u8*)cur+12);
base+=idx;
val=*(u16*)base;
bp=(u8*)&buf;
buf=((Result(*)(void*,u16))((void**)vt)[4])(entry,val);
func_080D314C(bp,bp,32);
func_08075744(p+32,value,bp,*(i32*)cur,*(i32*)((u8*)cur+4));
cur=(void**)((u8*)cur+28);
}
if ((i32)(*(u8*)(*(u8**)(p+8)+0x2210)<<30)<0) {
i32 value; i32 v; void *q;
value=SceneContext_GetResourceQueue(p);
v=SceneContext_GetTaskQueue(p);
q=p+28;
func_0803C58C(q,152,80,value,v);
}
}
