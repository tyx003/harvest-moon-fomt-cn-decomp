#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D30CC(void *p,i32 f,void *cb);
static inline void *take(void **p){void *q=*p;*p=0;return q;}
static inline void destroy(void *p){if(p)func_080D30CC(p,3,*(void **)(*(u8 **)((u8 *)p+0x5b4)+8));}
void func_080767F4(void *p,void **src){
void **dst=(void **)((u8 *)p+8); void *q=take(src);
if(q!=*dst)destroy(*dst);
*dst=q; destroy(*src);
}
