#include "prelude.h"

typedef struct O {void **vt;} O;
typedef struct F { O *p; void *aux; O **ref; O *saved;} F;
typedef struct __attribute__((packed)) {u8 v;} Byte;
void *__builtin_new(i32);void *sub_080A64A4(void*,i32);
O *func_08017348(void*,i32,i32,void**,Byte);
void _call_via_r2(void*,i32,void*);
O **func_0801F910(O **out,i32 a,i32 b,u8 c){
F f; O *p,*q;
f.aux=sub_080A64A4(__builtin_new(0xBC),a);
p=func_08017348(__builtin_new(0x10CC),a,b,&f.aux,(Byte){({c;})});
f.p=p;f.ref=&f.p;f.saved=p;
*(O *volatile *)((u8*)f.ref+(u32)p-(u32)f.saved)=0;
*out=p;q=*(O *volatile*)&f.p;
if(q)_call_via_r2(q,3,q->vt[2]);return out;}
