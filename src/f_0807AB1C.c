#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0807A0FC(void *);
typedef struct {u8 pad[0x840];u16 cur,old;union {i32 v;i16 h[2];} pos;i32 max;} A;
static inline i32 hi(void *q){return ((i16 *)q)[1];}
void func_0807AB1C(A *p,i32 d){i32 v,m;i32 t;u32 mask;u16 *q;p->old=p->cur&0xfff0;v=p->pos.v+d;p->pos.v=v;if(v<0)p->pos.v=0;else {m=p->max;if(v>m)p->pos.v=m;}t=hi(&p->pos);p->cur=t;q=&p->old;mask=0xfff0;if(*q!=(t&mask))func_0807A0FC(p);}
