#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void put(u8*p,i32 i,i32 off,i32 v){u8*b;p+=off;b=p+i;*(i16*)b=v;}
void func_0806E474(u8*p,i32 a,i32 b,i32 c,i32 d){i16*n;n=(i16*)(p+630);put(p,*n*8,70,a);put(p,*n*8,72,b);put(p,*n*8,74,c);put(p,*n*8,76,d);(*n)++;}
