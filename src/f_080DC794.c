#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E69DC[],D_080E69F4[],D_080E6A0C[],D_080E6A24[],D_080E6A3C[],D_080E6A54[],D_080E6A6C[],D_080E6A84[],D_080E6A9C[],D_080E6AB4[],D_080E6ACC[],D_080E6AE4[],D_080E6B14[];
void *func_080005D4(u32);
void func_08039C2C(void*,void*,i32,i32);
i32 func_08039ED8(void*,void*,i32);
void func_0803A128(void*,void*,i32,i32);
i32 GameDate_GetEffectiveSeason(void*);
typedef struct { unsigned char kind:4; unsigned char other:4; u8 pad[3]; i32 id; i16 x,y; signed int dir:4; unsigned int rest:28; } DDRecord;
typedef struct { u8 pad[0x4c]; void *vt; i32 id; i16 x,y; i32 fx,fy; u16 timer; u8 flag; } DDObj;
typedef struct { void *owner,*vt; u32 count; void *items[3]; } DDGroup;
typedef struct {i32 id; i16 x,y; signed int dir:4; unsigned int rest:28;} DDPayload;
static inline void InitDD(DDObj *p,DDPayload *r,void *vt)
{
 p->vt=vt; p->id=r->id; p->x=r->x; p->y=r->y;
 p->timer=0; p->flag=0; p->fx=p->x<<16; p->fy=p->y<<16;
}
static inline void Init(void*p,void*b,i32 id,i32 f){func_08039C2C(p,b,id,f);}
static inline u8 *VC(u8 *b){ return (*(u8*(**)(void*))(*(u8**)b+0x144))(b); }
static inline void Push(u8 *l, void *v) { if(*(u32*)l<=2){u32*q=(u32*)(l+(*(u32*)l*4+4)); if(q)*q=(u32)v; ++*(u32*)l;} }
#define BASIC(k,off,table) case k: p=func_080005D4(0x64); WD(data=(DDPayload*)&r->id) func_08039C2C(p,base,data->id+off,1); InitDD(p,data,table); break;
#define WD(x) do{do{do{do{do{do{do{do{do{do{x;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
void *func_080DC794(u8 *o)
{
 DDGroup *result;
 result=0;
 if(o[0x1c]) {
  DDGroup *g;
  DDRecord *records;
  u8 *base;
  u32 i;
  g=func_080005D4(0x18);
  records=*(DDRecord**)(o+0x18);
  g->owner=o; do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{g->vt=D_080E6B14;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0); g->count=(u32)result;
  base=*(u8**)o;
  for(i=0;i<3;i++) {
   DDRecord *r;
   DDObj *p;
   DDPayload *data;
   r=records+i;
   switch(r->kind) {
    BASIC(1,0x9b6,D_080E6AE4)
    BASIC(2,0x10,D_080E6ACC)
    BASIC(3,0x3db,D_080E6AB4)
    BASIC(4,0x806,D_080E6A9C)
    case 5:
     p=func_080005D4(0x6c); data=(DDPayload*)&r->id; func_08039C2C(p,base,data->id+0x202,1);
     InitDD(p,data,D_080E6A84); *(i32*)((u8*)p+0x68)=0; break;
    case 6: {
     u16 zero;
     p=func_080005D4(0x88); data=(DDPayload*)&r->id; func_08039C2C(p,base,data->id+0x2a3,1);
     p->vt=D_080E6A6C; p->id=r->id;
     *((u8*)p+0x79)=0xff;
     {u8 v=func_08039ED8(p,&p->id,data->dir); u8 *d=(u8*)p+0x78; u16 t=0; *d=v; p->timer=t; p->flag=0;} p->fx=p->x<<16; p->fy=p->y<<16;
     *((u8*)p+0x84)=0xf8; break; }
    BASIC(7,0x87b,D_080E6A54)
    BASIC(8,0x65c,D_080E6A3C)
    BASIC(9,0x8f9,D_080E6A24)
    BASIC(10,0x9a9,D_080E6A0C)
    case 11: p=func_080005D4(0x64); data=(DDPayload*)&r->id; Init(p,base,0x8fd,1); InitDD(p,data,D_080E69F4); break;
    case 12: p=func_080005D4(0x64); data=(DDPayload*)&r->id; func_08039C2C(p,base,0x15,0); InitDD(p,data,D_080E69DC); break;
    default: goto next;
   }
   Push((u8*)g+8,p);
next:
   r->kind=0;
  }
  result=g;
 } else {
  DDGroup *g;
  u8 *base;
  u8 *q;
  u32 mode;
  g=func_080005D4(0x18);
  g->owner=o; g->vt=D_080E6B14; g->count=(u32)result;
  base=*(u8**)o;
  q=(*(u8*(**)(void*))(*(u8**)base+0x144))(base);
  {u32 f=((u32)q[10]<<27)>>27; mode=0; if(f-6>11) mode=1;}
  q=VC(base);
  func_0803A128(g,base,GameDate_GetEffectiveSeason(q+8),mode);
  result=g;
 }
 return result;
}
