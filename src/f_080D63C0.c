#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);
void func_080D62B8(void *p,i32 f);
static inline void *end8(void *b){return b+(*(i32*)b*8+4);}
static inline void empty8(void *b){void *end=end8(b);void *it=b+4;while(it!=end)it+=8;}
void func_080D63C0(void *p,i32 f) {
 empty8(p+0xfc);
 empty8(p+8);
 if(1&f)func_08000608(p);
}
