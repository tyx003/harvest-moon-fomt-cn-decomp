#include "prelude.h"
#undef EC
u16 *func_080E354C(u16 *first, u16 *last, u16 *value);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void append(u8*p,u16*src){u32 n;u16*dest;n=*(u32*)p;if(n<=2){dest=(u16*)(p+(n*2+4));if(dest)*dest=*src;++*(u32*)p;}}void func_0809C038(u8*p,u16 v){u16 tmp;u16*end,*begin;tmp=v;begin=(u16*)(p+4);end=(u16*)(p+(*(u32*)p*2+4));if(func_080E354C(begin,end,&tmp)==end)append(p,&tmp);}
