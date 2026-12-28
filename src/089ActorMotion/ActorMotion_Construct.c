#include "prelude.h"
#define ActorMotion_ConstructBase func_0802B6D8
#define ActorMotion_Construct func_0802B754
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void ActorMotion_ConstructBase(void*,i32);
typedef struct {u8 pad[16];void *f10,*f14;} Obj;
void func_0801FB54(Obj*);
extern u8 D_080E5A34[];
typedef struct{u8 a,b;u16 pad;u32 w[6];} Tail;
typedef struct{u8 b;} Byte;
static inline void ib(u8*p){((Byte*)p)->b=0;}
static inline void ih(u16*p){*p=0;}
static inline void it(Tail*p){p->a=0;p->b=0;p->w[0]=0;p->w[1]=0;p->w[2]=0;p->w[3]=0;p->w[4]=0;p->w[5]=0;}
static inline u8* step(u8*p,i32 n){return p+n;}
void *ActorMotion_Construct(void*p,i32 a){u8*q=(u8*)p;ActorMotion_ConstructBase(p,a);*(void**)(q+20)=D_080E5A34;q+=0x34;ib(q);q=step(q,1);ib(q);q=step(q,3);it((Tail*)q);q+=0x1c;ib(q);q=step(q,2);ih((u16*)q);q=step(q,2);ib(q);q=step(q,1);ib(q);func_0801FB54((Obj*)p);return p;}
