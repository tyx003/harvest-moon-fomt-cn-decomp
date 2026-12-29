#include "prelude.h"
#undef EC

void func_0809DD0C(void *,i32); void func_080D314C(void *,const void *,u32); u32 func_080D3330(const void *); extern u8 D_08103BFC[]; typedef struct {u8 flag:1;u8 rest:7;} FlagsEA;
typedef struct {u32 x:8;} ByteEA; static inline void AEA(u8*q,u8*s){*q=*s;q++;((ByteEA*)q)->x=0;} static inline void BEA(FlagsEA*q){q->flag=0;}
void *func_0809E4A4(u8 *p,u8 *s,i32 n) {u8 *d;u32 len;func_0809DD0C(p,n);d=p+20;len=func_080D3330(D_08103BFC);if(len>12)len=12;func_080D314C(d,D_08103BFC,len);d[len]=0;AEA(p+36,s);BEA((FlagsEA*)(p+38)); return p;}
