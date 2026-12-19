#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void back(i32 *first,i32 *last,i32 *dest){i32 n=last-first;while(n>0){--dest;--last;*dest=*last;--n;}}
i32 *func_080D74F8(i32 *out,i32 *p,i32 v){volatile i32 save=v;volatile i32 old=*(i32*)((char*)p+(*p<<2));i32 *first=p+1;i32 *dest=(i32*)((u8*)p+(((*p&0x3fffffff)*4)+4));back(first,dest-1,dest);p[1]=save;*out=old;return out;}
