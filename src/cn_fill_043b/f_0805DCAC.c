#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805DCAC(u8*p,i32 a,i32 b,i32 c,i32 d){{i32 n;u8*q;n=*(i16*)(p+718)*8;q=p+334;*(i16*)(q+n)=a;}{i32 n;u8*q;n=*(i16*)(p+718)*8;q=p+336;*(i16*)(q+n)=b;}{i32 n;u8*q;n=*(i16*)(p+718)*8;q=p+338;*(i16*)(q+n)=c;}{i32 n;u8*q;n=*(i16*)(p+718)*8;q=p+340;*(i16*)(q+n)=d;}(*(u16*)(p+718))++;}
