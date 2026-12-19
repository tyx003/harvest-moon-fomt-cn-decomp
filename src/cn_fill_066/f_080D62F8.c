#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 a,b; } E; typedef struct {u32 w0; u8 b0:1,b1:1,rest:6;u32 count;E arr[30];u32 count2;E arr2[4];E v120,v128;} Obj;
static inline E* finish(E*p,u32 n){return (E*)(n*8+(u32)p);}
static inline void cp(E*s,E*e,E*d){ while(s!=e){if(d)*d=*s;s++;d++;}}static inline void block(u32*d,u32*s){u32 n;E*p,*e;*d=0;n=*s;p=(E*)(s+1);e=finish(p,n);cp(p,e,(E*)(d+1));*d=n;}void *func_080D62F8(Obj*d,Obj*s){d->w0=s->w0;d->b0=s->b0;d->b1=s->b1;block(&d->count,&s->count);block(&d->count2,&s->count2);d->v120=s->v120;d->v128=s->v128;return d;}
