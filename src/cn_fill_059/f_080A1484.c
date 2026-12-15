#include "prelude.h"
#undef EC

typedef struct __attribute__((packed)) {u8 v:8;} ByteBits;
typedef struct 
{
  u8 pad[7];
  u8 f0 : 3;
  u8 f1 : 3;
  u8 f2a : 2;
  u16 f2b : 1;
  u16 f3 : 3;
  u16 f4 : 3;
  u16 f5 : 3;
  u16 f6 : 3;
  u16 f7 : 3;
  u16 f8 : 3;
  u16 f9 : 3;
  u16 f10 : 3;
  u16 f11 : 3;
  u16 f12 : 3;
  u16 f13a : 1;
  u8 f13b : 2;
  u8 f14 : 3;
} Fields;
void func_080A1484(Fields *p){i32 i; for(i=0;i<7;i++) ((ByteBits*)p)[i].v = -1;
p->f0=6;
p->f1=6;
p->f2a=2;p->f2b=1;
p->f3=6;
p->f4=6;
p->f5=6;
p->f6=6;
p->f7=6;
p->f8=6;
p->f9=6;
p->f10=6;
p->f11=6;
p->f12=6;
p->f13a=1;p->f13b=0;
p->f14=1;}
