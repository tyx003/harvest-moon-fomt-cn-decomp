#define SavedActorActions_UpdateActionAndCycleCounter func_08020208
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i16 a,b,c,d;} Rect202;
Rect202 func_08020034(i16 *p);
i32 func_0802007C(void);
i32 func_08021054(void *);
i32 func_0809B580(void *,i32 *);
void func_080201A4(void *p,i32 n);
i32 func_08020260();
i32 func_080D30C8(void *,i32);
typedef struct {u8 pad[16];void *q;u8 pad2[16];u16 n,max;u8 pad3[8];u8 flag;} Obj20488;
void SavedActorActions_UpdateActionAndCycleCounter(Obj20488 *p){u16 n,v;void *q;func_08020260();p->flag=0;n=p->n;if(n)p->n=n-1;else p->n=p->max;q=p->q;if(q)func_080D30C8(q,*(i32 *)(*(u8 **)((u8 *)q+4)+12));}
