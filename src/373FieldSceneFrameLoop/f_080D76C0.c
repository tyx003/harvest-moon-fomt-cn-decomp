#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 key;u16 pad;u32 value;} Entry;
Entry *func_080D7684(Entry *p,Entry *end,u32 *key);
void **func_080D30CC(void**,u32,i32);
void func_080D76C0(void *p){u32 i=1;void ***slot=(void***)((u8*)p+168);do{void **o=*slot;void **q=func_080D30CC(o,i,*(i32*)((u8*)*o+64));if(q)func_080D30CC(q,3,*(i32*)((u8*)q[5]+60));i++;}while(i<=35);}
i32 *func_080D74F8(i32 *out,i32 *p,i32 v);
i32 *func_080D74B4(i32 *out,i32 *p,i32 v);
