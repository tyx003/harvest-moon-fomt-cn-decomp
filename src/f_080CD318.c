#include "prelude.h"
#undef EC

extern u32 D_08118A74[];
extern u32 D_08118A78[];
typedef struct {u8 pad[0x27C];u8 flag;u8 pad2[0x1B];u32 v;} V;
typedef struct {u8 pad[0x78];V *p78,*p7C;} Sub;
typedef struct {Sub *sub;i32 unk4,unk8,unkC,unk10;} S;
static inline u8 getFlag(V *p){u8 *q=(u8*)p;q+=0x27C;return *q;}
static inline i32 getV(V *p){return p->v;}
i32 func_080CD318(S *arg0){
u32 *table; i32 v,d,x,r2,r4;
arg0->unkC=getV(arg0->sub->p78);
arg0->unk10=getV(arg0->sub->p7C)+9;
table=D_08118A74; x=arg0->unk4;
{u8 *p=(u8*)table;u32 off=x*16;p+=4;v=*(i32*)(off+p);}
if(x==0){x=arg0->unk8;if(x==9)goto common;d=x-1;}
else if(x==9){x=arg0->unk8;if(x==0)goto common;d=x-10;}
else goto common;
v=x-4;if((u32)d<=3)v=x;
common:
if(v<=8){r2=arg0->unk4;if(v==0&&getFlag(arg0->sub->p78)==0)v=r2-4;
while(v>arg0->unkC){v=D_08118A78[v*4];if(v==0&&getFlag(arg0->sub->p78)==0)v=r2;}}
else {r2=arg0->unk4;if(v==9&&getFlag(arg0->sub->p7C)==0)v=r2-4;
while(v>arg0->unk10){v=D_08118A78[v*4];if(v==9&&getFlag(arg0->sub->p7C)==0)v=r2;}}
if(v!=r2){arg0->unk8=r2;arg0->unk4=v;}return v;
}
