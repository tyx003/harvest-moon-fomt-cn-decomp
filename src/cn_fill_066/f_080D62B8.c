#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
void func_080D62B8(void *p,i32 f) {
 void *e1;void *e2;void *i2;void *i1;
 e1=(void*)(*(i32*)(p+0x24)*2+(u32)p+0x28);i1=p+0x28;
 if(i1!=e1)do{i1+=2;}while(i1!=e1);
 e2=p+(*(i32*)p*4+4);i2=p+4;
 if(i2!=e2)do{i2+=4;}while(i2!=e2);
 if(1&f)func_08000608(p);
}
static inline void *end8(void *b){return b+(*(i32*)b*8+4);}
static inline void empty8(void *b){void *end=end8(b);void *it=b+4;while(it!=end)it+=8;}
void func_080D63C0(void *p,i32 f);
