/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileSceneCtor func_08004C60
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_080005D4(u32);
extern void *EntryName_ProfileSceneCtor(void *);
extern void func_080D30CC(void *, i32, void *);
typedef struct Transfer { void **from; void *value; } Transfer;
static inline void *take(Transfer *t) { void *v = t->value; *t->from = NULL; return v; }
void **func_080D33A0(void **dest) {
void *tmp; void *v; Transfer t; void **vt;
v=EntryName_ProfileSceneCtor(func_080005D4(4));
tmp=v; t.from=&tmp; t.value=v;
*dest=take(&t);
if(tmp!=NULL) { vt=*(void ***)tmp; func_080D30CC(tmp,3,vt[2]); }
return dest;
}
