/* HMcn semantic names: generated ABI aliases */
#define SceneWindowsAndObjectCache_DestroyAndClearFieldObjectSlot func_0801FAA0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_080A584C(i32);
extern u8 D_080E629C[];
static inline void **slots(void *p) { return (void **)((u8 *)p+8); }
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_0801FAD0(void *p);
void SceneWindowsAndObjectCache_DestroyAndClearFieldObjectSlot(void *p, i32 i) {
 void **slot=slots(p)+i; void *obj=*slot;
 if(obj) { ((void (*)(void *,i32))F(F(obj,void *,20),void *,8))(obj,3); *slot=0; }
}

typedef struct __attribute__((packed)) { unsigned short id:10; unsigned int x:16; unsigned int y:16; } Packed;
void *func_0801FB0C(void *p,i32 v,Packed *data);
void *func_0801FA88(void *p,i32 i);
