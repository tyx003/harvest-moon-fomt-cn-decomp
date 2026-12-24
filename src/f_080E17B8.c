/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_080E1860(void *object, i32 flags);
extern void func_080CFAE4(void *ptr);
extern void func_0807532C(void *object, i32 flags);
extern void SceneContext_Destroy(void *object, i32 flags);
extern void func_080D30CC(void *object, i32 flags, void *callback);
static inline void freeVector(void *v) { void *allocation; allocation=*(void **)v; if(allocation) func_080CFAE4(allocation); }
void func_080E17B8(void *p,i32 flags) {
u8 *first,*last,*vec,*end,*it,*a,*b; void *q;
first=(u8*)p+0xE0;
if(first) {last=(u8*)p+0x1A0; if(first!=last) { u8 *saved; saved=first; do {last-=48;func_080E1860(last,0);}while(saved!=last);}}
vec=(u8*)p+0xD0;end=*(u8**)(vec+4);it=*(u8**)vec;
a=(u8*)p+0xA0;b=(u8*)p+24;
while(it!=end) it+=28;
freeVector(vec);
*(u32*)a=(u32)D_080E4E68;*(u32*)((u8*)p+32)=(u32)D_080E4E68;
func_0807532C(b,2);q=*(void**)((u8*)p+12);
if(q)func_080D30CC(q,3,*(void**)(*(u8**)q+8));
SceneContext_Destroy(p,flags);
}
