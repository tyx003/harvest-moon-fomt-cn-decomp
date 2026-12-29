/* HMcn semantic names: generated ABI aliases */
#define SceneController_Construct func_08011DA4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_080005D4(u32);
extern void *SceneController_Construct(void *,u32,void *);
extern void func_080D30CC(void *,i32,void *);
typedef struct {void **from;void *value;} Transfer;
static inline void *take(Transfer*t){void*v=t->value;*t->from=NULL;return v;}
void **func_080DB9F8(void **dest,u32 *in){void *tmp;void*v;Transfer t;void **vt;
v=SceneController_Construct(func_080005D4(8),in[1],in+2);
tmp=v;t.from=&tmp;t.value=v;*dest=take(&t);
if(tmp!=NULL){vt=*(void***)tmp;func_080D30CC(tmp,3,vt[2]);}return dest;}
