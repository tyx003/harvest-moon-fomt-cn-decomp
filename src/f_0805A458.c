#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void put(u8*p,i32 i,i32 off,i16 v){u8*b;p+=off;b=p+i;*(i16*)b=v;}
void func_0805A458(u8*p,i16 x,i16 y,i16 t,i32 v){i16*c;c=(i16*)(p+0x8B8);put(p,*c*8,0x738,x);put(p,*c*8,0x73A,y);put(p,*c*8,0x73C,t);put(p,*c*8,0x73E,v);(*c)++;}
