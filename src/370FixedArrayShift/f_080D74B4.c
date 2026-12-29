#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 key;u16 pad;u32 value;} Entry;
Entry *func_080D7684(Entry *p,Entry *end,u32 *key);
void **func_080D30CC(void**,u32,i32);
void func_080D76C0(void *p);
static inline void put(i32 *p,i32 i,volatile i32 *v){i32 *q=(i32*)((u8*)p+i*4);*q=*v;}
static inline void back(i32 *first,i32 *last,i32 *dest){i32 n=last-first;while(n>0){--dest;--last;*dest=*last;--n;}}
static inline void forward(i32 *first,i32 *last,i32 *dest){i32 n=last-first;while(n>0){*dest++=*first++;--n;}}
i32 *func_080D74F8(i32 *out,i32 *p,i32 v);
i32 *func_080D74B4(i32 *out,i32 *p,i32 v){volatile i32 save=v;i32 *dest=p+1;volatile i32 old=p[1];i32 *end=(i32*)((u8*)p+(*p*4+4));forward(dest+1,end,dest);put(p,*p,&save);*out=old;return out;}
