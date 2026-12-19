#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_084E03EC[]; void *func_080D314C(void *,const void *,u32);
typedef struct Pair {i32 a,b;} Pair;
static inline Pair choose(i32 n){Pair v; switch(n){case 0:default:v.a=11;v.b=12;break;case 1:v.a=13;v.b=14;break;case 2:v.a=15;v.b=16;break;case 3:v.a=17;v.b=18;break;}return v;}
void func_0803CD90(u8 **p,i32 n){Pair v;u8*q=*p;u8*src; v=choose(n);func_080D314C(q+0x84,D_084E03EC+v.a*32,32);q[0x18c]=1;src=D_084E03EC+v.b*32;func_080D314C(q+0xa4,src,32);q[0x18c]=1;}
